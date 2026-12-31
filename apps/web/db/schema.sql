-- 配料侦探 v3：脱离 Supabase，直连 Postgres
-- 执行方式：cd apps/web && node scripts/db-init.mjs（幂等，可重复执行）

create schema if not exists ingredient_detective;
create extension if not exists pgcrypto;

create table if not exists ingredient_detective.users (
  id uuid primary key default gen_random_uuid(),
  email text not null,
  password_hash text not null,
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create unique index if not exists users_email_lower_idx
  on ingredient_detective.users (lower(email));

create table if not exists ingredient_detective.refresh_tokens (
  token_hash text primary key,
  user_id uuid not null references ingredient_detective.users(id) on delete cascade,
  expires_at timestamptz not null,
  revoked_at timestamptz,
  created_at timestamptz not null default now()
);

create index if not exists refresh_tokens_user_idx
  on ingredient_detective.refresh_tokens (user_id);

-- 每个安装标识共用一次体验。仅保存摘要和占用状态，不关联账号或分析内容。
create table if not exists ingredient_detective.guest_trials (
  token_hash text primary key,
  request_id uuid not null,
  started_at timestamptz not null default now(),
  completed_at timestamptz
);

create index if not exists guest_trials_completed_idx
  on ingredient_detective.guest_trials (completed_at) where completed_at is not null;

create table if not exists ingredient_detective.analysis_results (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references ingredient_detective.users(id) on delete cascade,
  source_type text not null check (source_type in ('image', 'manual')),
  image_filename text,
  ingredient_lines jsonb not null default '[]'::jsonb,
  raw_ocr_text text,
  food_name text not null,
  health_score numeric(4, 2) not null,
  result jsonb not null,
  cache_hit boolean not null default false,
  schema_version integer not null default 1,
  score_version text,
  score_breakdown jsonb,
  created_at timestamptz not null default now()
);

create index if not exists analysis_results_user_created_idx
  on ingredient_detective.analysis_results (user_id, created_at desc);

create index if not exists analysis_results_user_day_idx
  on ingredient_detective.analysis_results (user_id, created_at desc)
  where cache_hit = false;

create index if not exists analysis_results_global_day_idx
  on ingredient_detective.analysis_results (created_at desc)
  where cache_hit = false;

create table if not exists ingredient_detective.analysis_cache (
  cache_key text primary key,
  lang text not null,
  schema_version integer not null,
  score_version text not null,
  prompt_version text not null,
  payload jsonb not null,
  created_at timestamptz not null default now(),
  last_hit_at timestamptz,
  hits integer not null default 0
);

-- 可选：清理 180 天未命中的缓存
-- delete from ingredient_detective.analysis_cache
-- where coalesce(last_hit_at, created_at) < now() - interval '180 days';

-- ===== 卡牌对决（docs/card-duel-design.md）=====

create table if not exists ingredient_detective.card_profiles (
  user_id uuid primary key references ingredient_detective.users(id) on delete cascade,
  points integer not null default 100,
  lifetime_points integer not null default 100,
  analysis_level integer not null default 0,
  duel_level integer not null default 0,
  market_level integer not null default 0,
  wins integer not null default 0,
  losses integer not null default 0,
  draws integer not null default 0,
  updated_at timestamptz not null default now()
);

create table if not exists ingredient_detective.cards (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references ingredient_detective.users(id) on delete cascade,
  analysis_id uuid references ingredient_detective.analysis_results(id) on delete set null,
  fingerprint text not null,
  food_name text not null,
  category text not null,
  card_no text not null,
  health_value numeric(4, 2) not null,
  harm_value numeric(4, 2) not null,
  ingredient_count integer not null,
  additive_count integer not null,
  high_risk_count integer not null,
  caution_count integer not null,
  processing_level text not null,
  rarity text not null check (rarity in ('common', 'rare', 'epic', 'legendary')),
  verification text not null check (verification in ('verified', 'unverified')),
  score_version text not null,
  face jsonb not null,
  back jsonb not null,
  created_at timestamptz not null default now(),
  unique (user_id, fingerprint)
);

create index if not exists cards_user_created_idx
  on ingredient_detective.cards (user_id, created_at desc);

create table if not exists ingredient_detective.market_listings (
  id uuid primary key default gen_random_uuid(),
  card_id uuid not null references ingredient_detective.cards(id) on delete cascade,
  owner_id uuid not null references ingredient_detective.users(id) on delete cascade,
  status text not null default 'open' check (status in ('open', 'closed', 'cancelled')),
  challenge_count integer not null default 0,
  max_challenges integer not null default 3,
  created_at timestamptz not null default now(),
  closed_at timestamptz
);

-- 一张卡同时只能有一条有效挂单
create unique index if not exists market_open_card_idx
  on ingredient_detective.market_listings (card_id)
  where status = 'open';

create index if not exists market_open_created_idx
  on ingredient_detective.market_listings (status, created_at desc);

create table if not exists ingredient_detective.duels (
  id uuid primary key default gen_random_uuid(),
  listing_id uuid references ingredient_detective.market_listings(id) on delete set null,
  challenger_id uuid not null references ingredient_detective.users(id) on delete cascade,
  owner_id uuid not null references ingredient_detective.users(id) on delete cascade,
  challenger_card_id uuid not null references ingredient_detective.cards(id) on delete cascade,
  defender_card_id uuid not null references ingredient_detective.cards(id) on delete cascade,
  dimension text not null check (dimension in ('health', 'harm')),
  challenger_value numeric(4, 2) not null,
  defender_value numeric(4, 2) not null,
  outcome text not null check (outcome in ('challenger', 'owner', 'draw')),
  challenger_points integer not null,
  owner_points integer not null,
  seen_by_challenger boolean not null default false,
  seen_by_owner boolean not null default false,
  created_at timestamptz not null default now()
);

create index if not exists duels_challenger_created_idx
  on ingredient_detective.duels (challenger_id, created_at desc);

create index if not exists duels_owner_created_idx
  on ingredient_detective.duels (owner_id, created_at desc);

-- 当天加购的配额：分析次数 / 出战次数 / 挂卡位，次日自动失效。
create table if not exists ingredient_detective.analysis_boosts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references ingredient_detective.users(id) on delete cascade,
  kind text not null default 'analysis',
  cost integer not null default 60,
  created_at timestamptz not null default now()
);

-- 已有库补列（幂等）
alter table ingredient_detective.analysis_boosts
  add column if not exists kind text not null default 'analysis';

create index if not exists analysis_boosts_user_kind_created_idx
  on ingredient_detective.analysis_boosts (user_id, kind, created_at desc);

-- Meal estimates store only the original structured estimate, never the photo.
create table if not exists ingredient_detective.calorie_results (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references ingredient_detective.users(id) on delete cascade,
  result jsonb not null,
  created_at timestamptz not null default now()
);
create index if not exists calorie_results_created_idx
  on ingredient_detective.calorie_results(created_at, user_id);

-- Original nutritional values remain immutable during edits. Null entries mean removed foods.
alter table ingredient_detective.calorie_results
  add column if not exists portions jsonb,
  add column if not exists deleted_at timestamptz;
create index if not exists calorie_history_user_created_idx
  on ingredient_detective.calorie_results(user_id, created_at desc) where deleted_at is null;

-- Existing estimates participate by default, and can be excluded individually.
alter table ingredient_detective.calorie_results
  add column if not exists included boolean not null default true;

-- Keep the meal time separate from the server-side quota event.
alter table ingredient_detective.calorie_results
  add column if not exists captured_at timestamptz,
  add column if not exists meal_type text check (meal_type in ('breakfast','lunch','dinner','snack'));
create index if not exists calorie_history_capture_idx
  on ingredient_detective.calorie_results(user_id, (coalesce(captured_at,created_at)) desc)
  where deleted_at is null;
