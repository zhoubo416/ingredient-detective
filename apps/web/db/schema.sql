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
