-- 官方卡池：市场冷启动种子数据（设计文档 docs/card-duel-design.md §5）
-- 生成方式：复用 shared/card-game.ts 的铸卡规则，卡面/卡背与线上完全一致。
-- 执行：cd apps/web && npm run seed:market
-- 幂等：固定 UUID + ON CONFLICT DO NOTHING / NOT EXISTS，可重复执行。

-- 撤下历史挂单中的测试卡与无效卡（仅这两张已知卡片，不影响其他挂单）
update ingredient_detective.market_listings
set status = 'cancelled', closed_at = now()
where status = 'open'
  and card_id in (
    'de754086-abd6-4748-8313-716273635e58', -- 测试碳酸饮料
    '99a01a19-52e0-473a-af7d-459d1e3ec584'  -- 未提供（配料表信息缺失）
  );

-- 卡池运营账号
insert into ingredient_detective.users (id, email, password_hash, metadata, created_at, updated_at)
values
  ('7e3a1c10-1111-4a01-9c01-000000000001', 'curator.01@ingredient-detective.com', 'scrypt$16384$8$1$z1rL4WY9fjVaGYoGoT0Rxg==$XmZSAUGrXM1DkepdfW/Iu+/UdpPs6zKzmb7wDdrlwCnVKUBO69me/MB7QwgsUcLi7k1LydTE0O69MKqfPEPKuw==', '{}'::jsonb, now() - interval '52 days', now() - interval '52 days'),
  ('c41d7b02-2222-4a02-9c02-000000000002', 'curator.02@ingredient-detective.com', 'scrypt$16384$8$1$xIVfp2HJm93gojdbc5qJVw==$abzgBxuNp+TSD7I2RG+osx24lHCXg1r8x98J32mKyx0Tpa2ZF2k7clbIqy+f2RzaaC6Aw00yBaSB7dwtyRtJpw==', '{}'::jsonb, now() - interval '44 days', now() - interval '44 days'),
  ('2b9f4d33-3333-4a03-9c03-000000000003', 'curator.03@ingredient-detective.com', 'scrypt$16384$8$1$sRgylrdPQ/nJudBq/pt6ig==$volYMzoZqjCVsbqVKkus1pUUlcGA4cP/vyWo4Fs3+WczDJoBBgYV75ryzUByO98QI3pq8T7I0C9KvpF0/Ccefg==', '{}'::jsonb, now() - interval '36 days', now() - interval '36 days'),
  ('e5d2a844-4444-4a04-9c04-000000000004', 'curator.04@ingredient-detective.com', 'scrypt$16384$8$1$ZNBYA5W7ajhPa4oO9MOxdw==$T+OBsbCMXHrwILMTLdhgsVEp5ZxBePRiiWF7X/NmNOjdHXJVFMv6uuQvA/81hPEdim9mWTbVGnJyvr92pH68xA==', '{}'::jsonb, now() - interval '31 days', now() - interval '31 days')
on conflict do nothing;

-- 积分档案
insert into ingredient_detective.card_profiles (user_id, points, lifetime_points, analysis_level, duel_level, market_level, wins, losses, draws, updated_at)
values
  ('7e3a1c10-1111-4a01-9c01-000000000001', 268, 642, 1, 1, 0, 14, 9, 3, now() - interval '51 days'),
  ('c41d7b02-2222-4a02-9c02-000000000002', 182, 421, 0, 1, 0, 9, 11, 2, now() - interval '43 days'),
  ('2b9f4d33-3333-4a03-9c03-000000000003', 96, 314, 0, 0, 0, 6, 8, 1, now() - interval '35 days'),
  ('e5d2a844-4444-4a04-9c04-000000000004', 344, 886, 2, 2, 1, 21, 12, 4, now() - interval '30 days')
on conflict (user_id) do nothing;

-- 卡牌
insert into ingredient_detective.cards (
  id, user_id, analysis_id, fingerprint, food_name, category, card_no,
  health_value, harm_value, ingredient_count, additive_count, high_risk_count,
  caution_count, processing_level, rarity, verification, score_version, face, back, created_at
) values (
  'c0000001-0000-4000-8000-000000000001', '7e3a1c10-1111-4a01-9c01-000000000001', null, 'f4b67e347e18384dacd76e2c0f7cf132bb7825a846b25d95ce87ed29d79bea76',
  '即食燕麦片', '即食燕麦片', '#F4B',
  8.6, 0, 4, 1, 0,
  0, 'light', 'legendary', 'verified', '2026-11-r1',
  $json${"category":"即食燕麦片","cardNo":"#F4B","healthValue":8.6,"harmValue":0,"ingredientCount":4,"additiveCount":1,"highRiskCount":0,"cautionCount":0,"processingLevel":"light","rarity":"legendary","ingredients":[{"name":"燕麦片","position":1,"isAdditive":false,"riskLevel":"normal","role":"主要原料","masked":false},{"name":"燕麦麸皮","position":2,"isAdditive":false,"riskLevel":"normal","role":"膳食纤维来源","masked":false},{"name":"菊粉","position":3,"isAdditive":false,"riskLevel":"safe","role":"膳食纤维","masked":false},{"name":"维生素E","position":4,"isAdditive":true,"riskLevel":"safe","role":"抗氧化剂","masked":true}],"highlight":"配料表极简","scoreVersion":"2026-11-r1"}$json$::jsonb, $json${"category":"即食燕麦片","cardNo":"#F4B","rarity":"legendary","ingredientCount":4,"additiveCount":1,"highRiskCount":0,"processingLevel":"light","preview":[{"label":"燕麦片","masked":false},{"label":"燕麦麸皮","masked":false},{"label":"菊粉","masked":false},{"label":"████","masked":true}],"hint":"配料表看起来相当干净"}$json$::jsonb, now() - interval '14 days 4 hours 48 minutes'
)
on conflict (user_id, fingerprint) do nothing;

insert into ingredient_detective.cards (
  id, user_id, analysis_id, fingerprint, food_name, category, card_no,
  health_value, harm_value, ingredient_count, additive_count, high_risk_count,
  caution_count, processing_level, rarity, verification, score_version, face, back, created_at
) values (
  'c0000001-0000-4000-8000-000000000002', '7e3a1c10-1111-4a01-9c01-000000000001', null, 'b67494967cc05949a61f7004f95c51885c8c249b6357c47773861a4c7889e343',
  '番茄味薯片', '番茄味薯片', '#B67',
  4.3, 7, 8, 4, 1,
  4, 'high', 'rare', 'verified', '2026-11-r1',
  $json${"category":"番茄味薯片","cardNo":"#B67","healthValue":4.3,"harmValue":7,"ingredientCount":8,"additiveCount":4,"highRiskCount":1,"cautionCount":4,"processingLevel":"high","rarity":"rare","ingredients":[{"name":"马铃薯","position":1,"isAdditive":false,"riskLevel":"normal","role":"主要原料","masked":false},{"name":"植物油","position":2,"isAdditive":false,"riskLevel":"caution","role":"油炸用油","masked":true},{"name":"番茄粉","position":3,"isAdditive":false,"riskLevel":"normal","role":"调味","masked":false},{"name":"白砂糖","position":4,"isAdditive":false,"riskLevel":"caution","role":"调味","masked":true},{"name":"谷氨酸钠","position":5,"isAdditive":true,"riskLevel":"caution","role":"增味剂","masked":true},{"name":"食用香精","position":6,"isAdditive":true,"riskLevel":"caution","role":"增香","masked":true},{"name":"特丁基对苯二酚","position":7,"isAdditive":true,"riskLevel":"high","role":"抗氧化剂","masked":true},{"name":"柠檬酸","position":8,"isAdditive":true,"riskLevel":"safe","role":"酸度调节剂","masked":true}],"highlight":"争议成分：特丁基对苯二酚","scoreVersion":"2026-11-r1"}$json$::jsonb, $json${"category":"番茄味薯片","cardNo":"#B67","rarity":"rare","ingredientCount":8,"additiveCount":4,"highRiskCount":1,"processingLevel":"high","preview":[{"label":"马铃薯","masked":false},{"label":"███","masked":true},{"label":"番茄粉","masked":false},{"label":"███","masked":true},{"label":"████","masked":true},{"label":"████","masked":true}],"hint":"1 项成分被标注为高危"}$json$::jsonb, now() - interval '11 days 12 hours'
)
on conflict (user_id, fingerprint) do nothing;

insert into ingredient_detective.cards (
  id, user_id, analysis_id, fingerprint, food_name, category, card_no,
  health_value, harm_value, ingredient_count, additive_count, high_risk_count,
  caution_count, processing_level, rarity, verification, score_version, face, back, created_at
) values (
  'c0000001-0000-4000-8000-000000000003', '7e3a1c10-1111-4a01-9c01-000000000001', null, 'ace3bbe80b1aaa4866a42f0bfeac0bd8cbad3cbeb5f11d54332ee8a78a6a93cf',
  '苏打饼干', '苏打饼干', '#ACE',
  5.8, 2, 5, 1, 0,
  2, 'medium', 'common', 'verified', '2026-11-r1',
  $json${"category":"苏打饼干","cardNo":"#ACE","healthValue":5.8,"harmValue":2,"ingredientCount":5,"additiveCount":1,"highRiskCount":0,"cautionCount":2,"processingLevel":"medium","rarity":"common","ingredients":[{"name":"小麦粉","position":1,"isAdditive":false,"riskLevel":"normal","role":"主要原料","masked":false},{"name":"植物油","position":2,"isAdditive":false,"riskLevel":"caution","role":"起酥用油","masked":true},{"name":"食用盐","position":3,"isAdditive":false,"riskLevel":"caution","role":"调味","masked":true},{"name":"碳酸氢钠","position":4,"isAdditive":true,"riskLevel":"safe","role":"膨松剂","masked":true},{"name":"酵母","position":5,"isAdditive":false,"riskLevel":"normal","role":"发酵","masked":false}],"highlight":"需留意：植物油","scoreVersion":"2026-11-r1"}$json$::jsonb, $json${"category":"苏打饼干","cardNo":"#ACE","rarity":"common","ingredientCount":5,"additiveCount":1,"highRiskCount":0,"processingLevel":"medium","preview":[{"label":"小麦粉","masked":false},{"label":"███","masked":true},{"label":"███","masked":true},{"label":"████","masked":true},{"label":"酵母","masked":false}],"hint":"数据已锁定，翻牌揭晓"}$json$::jsonb, now() - interval '9 days 2 hours 24 minutes'
)
on conflict (user_id, fingerprint) do nothing;

insert into ingredient_detective.cards (
  id, user_id, analysis_id, fingerprint, food_name, category, card_no,
  health_value, harm_value, ingredient_count, additive_count, high_risk_count,
  caution_count, processing_level, rarity, verification, score_version, face, back, created_at
) values (
  'c0000002-0000-4000-8000-000000000004', 'c41d7b02-2222-4a02-9c02-000000000002', null, 'd7cd378e71f53ec909071c6509fd26b68804835c90c1d0892e0b112c93cab275',
  '无糖气泡水（白桃味）', '无糖气泡水（白桃味）', '#D7C',
  7.8, 2, 6, 4, 0,
  2, 'medium', 'epic', 'verified', '2026-11-r1',
  $json${"category":"无糖气泡水（白桃味）","cardNo":"#D7C","healthValue":7.8,"harmValue":2,"ingredientCount":6,"additiveCount":4,"highRiskCount":0,"cautionCount":2,"processingLevel":"medium","rarity":"epic","ingredients":[{"name":"水","position":1,"isAdditive":false,"riskLevel":"normal","role":"主要原料","masked":false},{"name":"二氧化碳","position":2,"isAdditive":true,"riskLevel":"safe","role":"气泡来源","masked":true},{"name":"赤藓糖醇","position":3,"isAdditive":true,"riskLevel":"safe","role":"甜味剂","masked":true},{"name":"柠檬酸","position":4,"isAdditive":true,"riskLevel":"caution","role":"酸度调节剂","masked":true},{"name":"食用香精","position":5,"isAdditive":true,"riskLevel":"caution","role":"增香","masked":true},{"name":"白桃汁","position":6,"isAdditive":false,"riskLevel":"normal","role":"风味来源","masked":false}],"highlight":"需留意：柠檬酸","scoreVersion":"2026-11-r1"}$json$::jsonb, $json${"category":"无糖气泡水（白桃味）","cardNo":"#D7C","rarity":"epic","ingredientCount":6,"additiveCount":4,"highRiskCount":0,"processingLevel":"medium","preview":[{"label":"水","masked":false},{"label":"████","masked":true},{"label":"████","masked":true},{"label":"███","masked":true},{"label":"████","masked":true},{"label":"白桃汁","masked":false}],"hint":"数据已锁定，翻牌揭晓"}$json$::jsonb, now() - interval '7 days 14 hours 24 minutes'
)
on conflict (user_id, fingerprint) do nothing;

insert into ingredient_detective.cards (
  id, user_id, analysis_id, fingerprint, food_name, category, card_no,
  health_value, harm_value, ingredient_count, additive_count, high_risk_count,
  caution_count, processing_level, rarity, verification, score_version, face, back, created_at
) values (
  'c0000002-0000-4000-8000-000000000005', 'c41d7b02-2222-4a02-9c02-000000000002', null, 'f7d78030f1c42a394f7120b12b6891cbcbe0b289c2892ae31ca6e29a32937ef4',
  '巧克力夹心饼干', '巧克力夹心饼干', '#F7D',
  3.6, 9, 9, 4, 2,
  3, 'high', 'epic', 'verified', '2026-11-r1',
  $json${"category":"巧克力夹心饼干","cardNo":"#F7D","healthValue":3.6,"harmValue":9,"ingredientCount":9,"additiveCount":4,"highRiskCount":2,"cautionCount":3,"processingLevel":"high","rarity":"epic","ingredients":[{"name":"小麦粉","position":1,"isAdditive":false,"riskLevel":"normal","role":"主要原料","masked":false},{"name":"白砂糖","position":2,"isAdditive":false,"riskLevel":"caution","role":"调味","masked":true},{"name":"植物油","position":3,"isAdditive":false,"riskLevel":"caution","role":"起酥用油","masked":true},{"name":"可可粉","position":4,"isAdditive":false,"riskLevel":"normal","role":"风味来源","masked":false},{"name":"氢化植物油","position":5,"isAdditive":false,"riskLevel":"high","role":"夹心用油","masked":true},{"name":"碳酸氢钠","position":6,"isAdditive":true,"riskLevel":"safe","role":"膨松剂","masked":true},{"name":"卵磷脂","position":7,"isAdditive":true,"riskLevel":"safe","role":"乳化剂","masked":true},{"name":"食用香精","position":8,"isAdditive":true,"riskLevel":"caution","role":"增香","masked":true},{"name":"胭脂红","position":9,"isAdditive":true,"riskLevel":"high","role":"着色剂","masked":true}],"highlight":"争议成分：氢化植物油","scoreVersion":"2026-11-r1"}$json$::jsonb, $json${"category":"巧克力夹心饼干","cardNo":"#F7D","rarity":"epic","ingredientCount":9,"additiveCount":4,"highRiskCount":2,"processingLevel":"high","preview":[{"label":"小麦粉","masked":false},{"label":"███","masked":true},{"label":"███","masked":true},{"label":"可可粉","masked":false},{"label":"████","masked":true},{"label":"████","masked":true}],"hint":"2 项成分被标注为高危"}$json$::jsonb, now() - interval '6 days 4 hours 48 minutes'
)
on conflict (user_id, fingerprint) do nothing;

insert into ingredient_detective.cards (
  id, user_id, analysis_id, fingerprint, food_name, category, card_no,
  health_value, harm_value, ingredient_count, additive_count, high_risk_count,
  caution_count, processing_level, rarity, verification, score_version, face, back, created_at
) values (
  'c0000002-0000-4000-8000-000000000006', 'c41d7b02-2222-4a02-9c02-000000000002', null, '2adaecab02307514479bec37639e4c4e3e9952afd6e0327b0ce748933e18002d',
  '乳酸菌饮品', '乳酸菌饮品', '#2AD',
  5.9, 4, 9, 5, 0,
  4, 'medium', 'rare', 'verified', '2026-11-r1',
  $json${"category":"乳酸菌饮品","cardNo":"#2AD","healthValue":5.9,"harmValue":4,"ingredientCount":9,"additiveCount":5,"highRiskCount":0,"cautionCount":4,"processingLevel":"medium","rarity":"rare","ingredients":[{"name":"水","position":1,"isAdditive":false,"riskLevel":"normal","role":"主要原料","masked":false},{"name":"白砂糖","position":2,"isAdditive":false,"riskLevel":"caution","role":"调味","masked":true},{"name":"脱脂乳粉","position":3,"isAdditive":false,"riskLevel":"normal","role":"乳基原料","masked":false},{"name":"乳酸菌","position":4,"isAdditive":false,"riskLevel":"normal","role":"发酵菌种","masked":false},{"name":"果胶","position":5,"isAdditive":true,"riskLevel":"safe","role":"增稠剂","masked":true},{"name":"柠檬酸","position":6,"isAdditive":true,"riskLevel":"caution","role":"酸度调节剂","masked":true},{"name":"三氯蔗糖","position":7,"isAdditive":true,"riskLevel":"caution","role":"甜味剂","masked":true},{"name":"羧甲基纤维素钠","position":8,"isAdditive":true,"riskLevel":"safe","role":"增稠剂","masked":true},{"name":"食用香精","position":9,"isAdditive":true,"riskLevel":"caution","role":"增香","masked":true}],"highlight":"需留意：白砂糖","scoreVersion":"2026-11-r1"}$json$::jsonb, $json${"category":"乳酸菌饮品","cardNo":"#2AD","rarity":"rare","ingredientCount":9,"additiveCount":5,"highRiskCount":0,"processingLevel":"medium","preview":[{"label":"水","masked":false},{"label":"███","masked":true},{"label":"脱脂乳粉","masked":false},{"label":"乳酸菌","masked":false},{"label":"██","masked":true},{"label":"███","masked":true}],"hint":"添加剂数量偏多"}$json$::jsonb, now() - interval '5 days 2 hours 24 minutes'
)
on conflict (user_id, fingerprint) do nothing;

insert into ingredient_detective.cards (
  id, user_id, analysis_id, fingerprint, food_name, category, card_no,
  health_value, harm_value, ingredient_count, additive_count, high_risk_count,
  caution_count, processing_level, rarity, verification, score_version, face, back, created_at
) values (
  'c0000003-0000-4000-8000-000000000007', '2b9f4d33-3333-4a03-9c03-000000000003', null, '09d302aae6cd1ab327cace7216f59d15464214470a66fcaa53191ed024622e96',
  '全麦吐司', '全麦吐司', '#09D',
  7.4, 3, 7, 2, 0,
  3, 'medium', 'rare', 'verified', '2026-11-r1',
  $json${"category":"全麦吐司","cardNo":"#09D","healthValue":7.4,"harmValue":3,"ingredientCount":7,"additiveCount":2,"highRiskCount":0,"cautionCount":3,"processingLevel":"medium","rarity":"rare","ingredients":[{"name":"全麦粉","position":1,"isAdditive":false,"riskLevel":"normal","role":"主要原料","masked":false},{"name":"水","position":2,"isAdditive":false,"riskLevel":"normal","role":"主要原料","masked":false},{"name":"酵母","position":3,"isAdditive":false,"riskLevel":"normal","role":"发酵","masked":false},{"name":"食用盐","position":4,"isAdditive":false,"riskLevel":"caution","role":"调味","masked":true},{"name":"植物油","position":5,"isAdditive":false,"riskLevel":"caution","role":"面团用油","masked":true},{"name":"山梨酸钾","position":6,"isAdditive":true,"riskLevel":"caution","role":"防腐剂","masked":true},{"name":"麦芽糖醇","position":7,"isAdditive":true,"riskLevel":"safe","role":"甜味剂","masked":true}],"highlight":"需留意：食用盐","scoreVersion":"2026-11-r1"}$json$::jsonb, $json${"category":"全麦吐司","cardNo":"#09D","rarity":"rare","ingredientCount":7,"additiveCount":2,"highRiskCount":0,"processingLevel":"medium","preview":[{"label":"全麦粉","masked":false},{"label":"水","masked":false},{"label":"酵母","masked":false},{"label":"███","masked":true},{"label":"███","masked":true},{"label":"████","masked":true}],"hint":"数据已锁定，翻牌揭晓"}$json$::jsonb, now() - interval '4 days 4 hours 48 minutes'
)
on conflict (user_id, fingerprint) do nothing;

insert into ingredient_detective.cards (
  id, user_id, analysis_id, fingerprint, food_name, category, card_no,
  health_value, harm_value, ingredient_count, additive_count, high_risk_count,
  caution_count, processing_level, rarity, verification, score_version, face, back, created_at
) values (
  'c0000003-0000-4000-8000-000000000008', '2b9f4d33-3333-4a03-9c03-000000000003', null, 'e33eb033bdd488704869bc1ea10838a5d8b3d1756c82af83f538f698f06fe64c',
  '卤味鸭脖', '卤味鸭脖', '#E33',
  3.8, 12, 12, 6, 2,
  6, 'high', 'legendary', 'verified', '2026-11-r1',
  $json${"category":"卤味鸭脖","cardNo":"#E33","healthValue":3.8,"harmValue":12,"ingredientCount":12,"additiveCount":6,"highRiskCount":2,"cautionCount":6,"processingLevel":"high","rarity":"legendary","ingredients":[{"name":"鸭脖","position":1,"isAdditive":false,"riskLevel":"normal","role":"主要原料","masked":false},{"name":"白砂糖","position":2,"isAdditive":false,"riskLevel":"caution","role":"调味","masked":true},{"name":"食用盐","position":3,"isAdditive":false,"riskLevel":"caution","role":"调味","masked":true},{"name":"酱油","position":4,"isAdditive":false,"riskLevel":"normal","role":"调味","masked":false},{"name":"辣椒","position":5,"isAdditive":false,"riskLevel":"normal","role":"调味","masked":false},{"name":"花椒","position":6,"isAdditive":false,"riskLevel":"normal","role":"调味","masked":false},{"name":"亚硝酸钠","position":7,"isAdditive":true,"riskLevel":"high","role":"护色剂","masked":true},{"name":"苯甲酸钠","position":8,"isAdditive":true,"riskLevel":"high","role":"防腐剂","masked":true},{"name":"山梨酸钾","position":9,"isAdditive":true,"riskLevel":"caution","role":"防腐剂","masked":true},{"name":"食用香精","position":10,"isAdditive":true,"riskLevel":"caution","role":"增香","masked":true},{"name":"红曲红","position":11,"isAdditive":true,"riskLevel":"caution","role":"着色剂","masked":true},{"name":"焦糖色","position":12,"isAdditive":true,"riskLevel":"caution","role":"着色剂","masked":true}],"highlight":"争议成分：亚硝酸钠","scoreVersion":"2026-11-r1"}$json$::jsonb, $json${"category":"卤味鸭脖","cardNo":"#E33","rarity":"legendary","ingredientCount":12,"additiveCount":6,"highRiskCount":2,"processingLevel":"high","preview":[{"label":"鸭脖","masked":false},{"label":"███","masked":true},{"label":"███","masked":true},{"label":"酱油","masked":false},{"label":"辣椒","masked":false},{"label":"花椒","masked":false}],"hint":"2 项成分被标注为高危"}$json$::jsonb, now() - interval '3 days 9 hours 36 minutes'
)
on conflict (user_id, fingerprint) do nothing;

insert into ingredient_detective.cards (
  id, user_id, analysis_id, fingerprint, food_name, category, card_no,
  health_value, harm_value, ingredient_count, additive_count, high_risk_count,
  caution_count, processing_level, rarity, verification, score_version, face, back, created_at
) values (
  'c0000003-0000-4000-8000-000000000009', '2b9f4d33-3333-4a03-9c03-000000000003', null, 'bbefbae4e745eeef2b84de24b44ad9cf3075655d514a314d55c6db66b7fdf244',
  '芒果干', '芒果干', '#BBE',
  6.3, 5, 5, 3, 1,
  2, 'medium', 'rare', 'verified', '2026-11-r1',
  $json${"category":"芒果干","cardNo":"#BBE","healthValue":6.3,"harmValue":5,"ingredientCount":5,"additiveCount":3,"highRiskCount":1,"cautionCount":2,"processingLevel":"medium","rarity":"rare","ingredients":[{"name":"芒果","position":1,"isAdditive":false,"riskLevel":"normal","role":"主要原料","masked":false},{"name":"白砂糖","position":2,"isAdditive":false,"riskLevel":"caution","role":"调味","masked":true},{"name":"柠檬酸","position":3,"isAdditive":true,"riskLevel":"safe","role":"酸度调节剂","masked":true},{"name":"焦亚硫酸钠","position":4,"isAdditive":true,"riskLevel":"high","role":"护色剂","masked":true},{"name":"食用香精","position":5,"isAdditive":true,"riskLevel":"caution","role":"增香","masked":true}],"highlight":"争议成分：焦亚硫酸钠","scoreVersion":"2026-11-r1"}$json$::jsonb, $json${"category":"芒果干","cardNo":"#BBE","rarity":"rare","ingredientCount":5,"additiveCount":3,"highRiskCount":1,"processingLevel":"medium","preview":[{"label":"芒果","masked":false},{"label":"███","masked":true},{"label":"███","masked":true},{"label":"████","masked":true},{"label":"████","masked":true}],"hint":"1 项成分被标注为高危"}$json$::jsonb, now() - interval '2 days 14 hours 24 minutes'
)
on conflict (user_id, fingerprint) do nothing;

insert into ingredient_detective.cards (
  id, user_id, analysis_id, fingerprint, food_name, category, card_no,
  health_value, harm_value, ingredient_count, additive_count, high_risk_count,
  caution_count, processing_level, rarity, verification, score_version, face, back, created_at
) values (
  'c0000004-0000-4000-8000-000000000010', 'e5d2a844-4444-4a04-9c04-000000000004', null, '0d19f8988ed03dd93d70c2a436a94aa516ff6a13880d84085dfacea3d6d74d7f',
  '冰红茶', '冰红茶', '#0D1',
  4.6, 2, 7, 4, 0,
  2, 'medium', 'common', 'verified', '2026-11-r1',
  $json${"category":"冰红茶","cardNo":"#0D1","healthValue":4.6,"harmValue":2,"ingredientCount":7,"additiveCount":4,"highRiskCount":0,"cautionCount":2,"processingLevel":"medium","rarity":"common","ingredients":[{"name":"水","position":1,"isAdditive":false,"riskLevel":"normal","role":"主要原料","masked":false},{"name":"白砂糖","position":2,"isAdditive":false,"riskLevel":"caution","role":"调味","masked":true},{"name":"红茶茶叶","position":3,"isAdditive":false,"riskLevel":"normal","role":"风味来源","masked":false},{"name":"柠檬酸","position":4,"isAdditive":true,"riskLevel":"safe","role":"酸度调节剂","masked":true},{"name":"柠檬酸钠","position":5,"isAdditive":true,"riskLevel":"safe","role":"酸度调节剂","masked":true},{"name":"维生素C","position":6,"isAdditive":true,"riskLevel":"safe","role":"抗氧化剂","masked":true},{"name":"食用香精","position":7,"isAdditive":true,"riskLevel":"caution","role":"增香","masked":true}],"highlight":"需留意：白砂糖","scoreVersion":"2026-11-r1"}$json$::jsonb, $json${"category":"冰红茶","cardNo":"#0D1","rarity":"common","ingredientCount":7,"additiveCount":4,"highRiskCount":0,"processingLevel":"medium","preview":[{"label":"水","masked":false},{"label":"███","masked":true},{"label":"红茶茶叶","masked":false},{"label":"███","masked":true},{"label":"████","masked":true},{"label":"████","masked":true}],"hint":"数据已锁定，翻牌揭晓"}$json$::jsonb, now() - interval '1 days 21 hours 36 minutes'
)
on conflict (user_id, fingerprint) do nothing;

insert into ingredient_detective.cards (
  id, user_id, analysis_id, fingerprint, food_name, category, card_no,
  health_value, harm_value, ingredient_count, additive_count, high_risk_count,
  caution_count, processing_level, rarity, verification, score_version, face, back, created_at
) values (
  'c0000004-0000-4000-8000-000000000011', 'e5d2a844-4444-4a04-9c04-000000000004', null, '5d58c2c3de7300562adaedf9e2da61976a4b649cb15db093674fda451704b17b',
  '火腿肠', '火腿肠', '#5D5',
  3.2, 8, 11, 4, 1,
  5, 'high', 'epic', 'verified', '2026-11-r1',
  $json${"category":"火腿肠","cardNo":"#5D5","healthValue":3.2,"harmValue":8,"ingredientCount":11,"additiveCount":4,"highRiskCount":1,"cautionCount":5,"processingLevel":"high","rarity":"epic","ingredients":[{"name":"猪肉","position":1,"isAdditive":false,"riskLevel":"normal","role":"主要原料","masked":false},{"name":"鸡肉","position":2,"isAdditive":false,"riskLevel":"normal","role":"主要原料","masked":false},{"name":"水","position":3,"isAdditive":false,"riskLevel":"normal","role":"主要原料","masked":false},{"name":"淀粉","position":4,"isAdditive":false,"riskLevel":"normal","role":"填充原料","masked":false},{"name":"大豆蛋白","position":5,"isAdditive":false,"riskLevel":"normal","role":"植物蛋白","masked":false},{"name":"食用盐","position":6,"isAdditive":false,"riskLevel":"caution","role":"调味","masked":true},{"name":"白砂糖","position":7,"isAdditive":false,"riskLevel":"caution","role":"调味","masked":true},{"name":"亚硝酸钠","position":8,"isAdditive":true,"riskLevel":"high","role":"护色剂","masked":true},{"name":"三聚磷酸钠","position":9,"isAdditive":true,"riskLevel":"caution","role":"水分保持剂","masked":true},{"name":"山梨酸钾","position":10,"isAdditive":true,"riskLevel":"caution","role":"防腐剂","masked":true},{"name":"食用香精","position":11,"isAdditive":true,"riskLevel":"caution","role":"增香","masked":true}],"highlight":"争议成分：亚硝酸钠","scoreVersion":"2026-11-r1"}$json$::jsonb, $json${"category":"火腿肠","cardNo":"#5D5","rarity":"epic","ingredientCount":11,"additiveCount":4,"highRiskCount":1,"processingLevel":"high","preview":[{"label":"猪肉","masked":false},{"label":"鸡肉","masked":false},{"label":"水","masked":false},{"label":"淀粉","masked":false},{"label":"大豆蛋白","masked":false},{"label":"███","masked":true}],"hint":"1 项成分被标注为高危"}$json$::jsonb, now() - interval '1 days 4 hours 48 minutes'
)
on conflict (user_id, fingerprint) do nothing;

insert into ingredient_detective.cards (
  id, user_id, analysis_id, fingerprint, food_name, category, card_no,
  health_value, harm_value, ingredient_count, additive_count, high_risk_count,
  caution_count, processing_level, rarity, verification, score_version, face, back, created_at
) values (
  'c0000004-0000-4000-8000-000000000012', 'e5d2a844-4444-4a04-9c04-000000000004', null, 'db871c4fd4773996bf1b9f8cd6fb2eed4aefef227da9620e4eda159e89719194',
  '三合一速溶咖啡', '三合一速溶咖啡', '#DB8',
  5.4, 3, 6, 3, 0,
  3, 'high', 'common', 'verified', '2026-11-r1',
  $json${"category":"三合一速溶咖啡","cardNo":"#DB8","healthValue":5.4,"harmValue":3,"ingredientCount":6,"additiveCount":3,"highRiskCount":0,"cautionCount":3,"processingLevel":"high","rarity":"common","ingredients":[{"name":"植脂末","position":1,"isAdditive":false,"riskLevel":"caution","role":"奶香来源","masked":true},{"name":"白砂糖","position":2,"isAdditive":false,"riskLevel":"caution","role":"调味","masked":true},{"name":"速溶咖啡","position":3,"isAdditive":false,"riskLevel":"normal","role":"主要原料","masked":false},{"name":"酪蛋白酸钠","position":4,"isAdditive":true,"riskLevel":"safe","role":"乳化剂","masked":true},{"name":"磷酸氢二钾","position":5,"isAdditive":true,"riskLevel":"safe","role":"酸度调节剂","masked":true},{"name":"食用香精","position":6,"isAdditive":true,"riskLevel":"caution","role":"增香","masked":true}],"highlight":"需留意：植脂末","scoreVersion":"2026-11-r1"}$json$::jsonb, $json${"category":"三合一速溶咖啡","cardNo":"#DB8","rarity":"common","ingredientCount":6,"additiveCount":3,"highRiskCount":0,"processingLevel":"high","preview":[{"label":"███","masked":true},{"label":"███","masked":true},{"label":"速溶咖啡","masked":false},{"label":"████","masked":true},{"label":"████","masked":true},{"label":"████","masked":true}],"hint":"数据已锁定，翻牌揭晓"}$json$::jsonb, now() - interval '14 hours 24 minutes'
)
on conflict (user_id, fingerprint) do nothing;

-- 市场挂单（每个卡池账号 3 张，符合基础挂卡位上限）
insert into ingredient_detective.market_listings (
  id, card_id, owner_id, status, challenge_count, max_challenges, created_at
)
select '10000001-0000-4000-8000-000000000001', 'c0000001-0000-4000-8000-000000000001', '7e3a1c10-1111-4a01-9c01-000000000001',
       'open', 0, 3, now() - interval '12 days 19 hours 12 minutes'
where exists (
  select 1 from ingredient_detective.cards where id = 'c0000001-0000-4000-8000-000000000001'
)
and not exists (
  select 1 from ingredient_detective.market_listings where card_id = 'c0000001-0000-4000-8000-000000000001'
);

insert into ingredient_detective.market_listings (
  id, card_id, owner_id, status, challenge_count, max_challenges, created_at
)
select '10000001-0000-4000-8000-000000000002', 'c0000001-0000-4000-8000-000000000002', '7e3a1c10-1111-4a01-9c01-000000000001',
       'open', 0, 3, now() - interval '10 days 21 hours 36 minutes'
where exists (
  select 1 from ingredient_detective.cards where id = 'c0000001-0000-4000-8000-000000000002'
)
and not exists (
  select 1 from ingredient_detective.market_listings where card_id = 'c0000001-0000-4000-8000-000000000002'
);

insert into ingredient_detective.market_listings (
  id, card_id, owner_id, status, challenge_count, max_challenges, created_at
)
select '10000001-0000-4000-8000-000000000003', 'c0000001-0000-4000-8000-000000000003', '7e3a1c10-1111-4a01-9c01-000000000001',
       'open', 0, 3, now() - interval '8 days 9 hours 36 minutes'
where exists (
  select 1 from ingredient_detective.cards where id = 'c0000001-0000-4000-8000-000000000003'
)
and not exists (
  select 1 from ingredient_detective.market_listings where card_id = 'c0000001-0000-4000-8000-000000000003'
);

insert into ingredient_detective.market_listings (
  id, card_id, owner_id, status, challenge_count, max_challenges, created_at
)
select '10000002-0000-4000-8000-000000000004', 'c0000002-0000-4000-8000-000000000004', 'c41d7b02-2222-4a02-9c02-000000000002',
       'open', 0, 3, now() - interval '6 days 21 hours 36 minutes'
where exists (
  select 1 from ingredient_detective.cards where id = 'c0000002-0000-4000-8000-000000000004'
)
and not exists (
  select 1 from ingredient_detective.market_listings where card_id = 'c0000002-0000-4000-8000-000000000004'
);

insert into ingredient_detective.market_listings (
  id, card_id, owner_id, status, challenge_count, max_challenges, created_at
)
select '10000002-0000-4000-8000-000000000005', 'c0000002-0000-4000-8000-000000000005', 'c41d7b02-2222-4a02-9c02-000000000002',
       'open', 0, 3, now() - interval '5 days 14 hours 24 minutes'
where exists (
  select 1 from ingredient_detective.cards where id = 'c0000002-0000-4000-8000-000000000005'
)
and not exists (
  select 1 from ingredient_detective.market_listings where card_id = 'c0000002-0000-4000-8000-000000000005'
);

insert into ingredient_detective.market_listings (
  id, card_id, owner_id, status, challenge_count, max_challenges, created_at
)
select '10000002-0000-4000-8000-000000000006', 'c0000002-0000-4000-8000-000000000006', 'c41d7b02-2222-4a02-9c02-000000000002',
       'open', 0, 3, now() - interval '4 days 16 hours 48 minutes'
where exists (
  select 1 from ingredient_detective.cards where id = 'c0000002-0000-4000-8000-000000000006'
)
and not exists (
  select 1 from ingredient_detective.market_listings where card_id = 'c0000002-0000-4000-8000-000000000006'
);

insert into ingredient_detective.market_listings (
  id, card_id, owner_id, status, challenge_count, max_challenges, created_at
)
select '10000003-0000-4000-8000-000000000007', 'c0000003-0000-4000-8000-000000000007', '2b9f4d33-3333-4a03-9c03-000000000003',
       'open', 0, 3, now() - interval '3 days 14 hours 24 minutes'
where exists (
  select 1 from ingredient_detective.cards where id = 'c0000003-0000-4000-8000-000000000007'
)
and not exists (
  select 1 from ingredient_detective.market_listings where card_id = 'c0000003-0000-4000-8000-000000000007'
);

insert into ingredient_detective.market_listings (
  id, card_id, owner_id, status, challenge_count, max_challenges, created_at
)
select '10000003-0000-4000-8000-000000000008', 'c0000003-0000-4000-8000-000000000008', '2b9f4d33-3333-4a03-9c03-000000000003',
       'open', 0, 3, now() - interval '2 days 19 hours 12 minutes'
where exists (
  select 1 from ingredient_detective.cards where id = 'c0000003-0000-4000-8000-000000000008'
)
and not exists (
  select 1 from ingredient_detective.market_listings where card_id = 'c0000003-0000-4000-8000-000000000008'
);

insert into ingredient_detective.market_listings (
  id, card_id, owner_id, status, challenge_count, max_challenges, created_at
)
select '10000003-0000-4000-8000-000000000009', 'c0000003-0000-4000-8000-000000000009', '2b9f4d33-3333-4a03-9c03-000000000003',
       'open', 0, 3, now() - interval '2 days 2 hours 24 minutes'
where exists (
  select 1 from ingredient_detective.cards where id = 'c0000003-0000-4000-8000-000000000009'
)
and not exists (
  select 1 from ingredient_detective.market_listings where card_id = 'c0000003-0000-4000-8000-000000000009'
);

insert into ingredient_detective.market_listings (
  id, card_id, owner_id, status, challenge_count, max_challenges, created_at
)
select '10000004-0000-4000-8000-000000000010', 'c0000004-0000-4000-8000-000000000010', 'e5d2a844-4444-4a04-9c04-000000000004',
       'open', 0, 3, now() - interval '1 days 9 hours 36 minutes'
where exists (
  select 1 from ingredient_detective.cards where id = 'c0000004-0000-4000-8000-000000000010'
)
and not exists (
  select 1 from ingredient_detective.market_listings where card_id = 'c0000004-0000-4000-8000-000000000010'
);

insert into ingredient_detective.market_listings (
  id, card_id, owner_id, status, challenge_count, max_challenges, created_at
)
select '10000004-0000-4000-8000-000000000011', 'c0000004-0000-4000-8000-000000000011', 'e5d2a844-4444-4a04-9c04-000000000004',
       'open', 0, 3, now() - interval '19 hours 12 minutes'
where exists (
  select 1 from ingredient_detective.cards where id = 'c0000004-0000-4000-8000-000000000011'
)
and not exists (
  select 1 from ingredient_detective.market_listings where card_id = 'c0000004-0000-4000-8000-000000000011'
);

insert into ingredient_detective.market_listings (
  id, card_id, owner_id, status, challenge_count, max_challenges, created_at
)
select '10000004-0000-4000-8000-000000000012', 'c0000004-0000-4000-8000-000000000012', 'e5d2a844-4444-4a04-9c04-000000000004',
       'open', 0, 3, now() - interval '6 hours'
where exists (
  select 1 from ingredient_detective.cards where id = 'c0000004-0000-4000-8000-000000000012'
)
and not exists (
  select 1 from ingredient_detective.market_listings where card_id = 'c0000004-0000-4000-8000-000000000012'
);
