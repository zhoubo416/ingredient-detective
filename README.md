# 配料侦探

配料侦探包含两套应用：

- Flutter 客户端：根目录，负责移动端 / Web 客户端界面
- Nuxt 后端与管理后台：[apps/web](apps/web)，负责登录、OCR、AI 分析、历史记录接口和 Web 后台

## 权限

- 首次打开默认选中配料分析。切换到热量估算或切回配料分析后，客户端会在本机保存选择。
- 游客每次安装可免费完成一次分析，配料与热量共用。拍照、选图、OCR、取消和分析失败不扣次。游客不发送健康档案，不保存结果、不铸卡，登录后使用账号独立的日配额。
- 游客凭据为首次游客请求时在本机生成的随机标识，仅 OCR、流式配料分析和热量估算接受 `Authorization: Guest <64 位十六进制标识>`。清除本地数据或重装可能获得新标识。服务端按标识摘要记录体验状态，按 IP 限流，部署时反向代理须用实际来源地址覆盖 `X-Forwarded-For`。
- 所有**已登录**用户均可使用拍照分析、相册上传分析、手动输入配料分析，不再区分 Pro
- 当前处于免费模式：`apps/web/server/utils/subscription.ts` 中的 `FREE_MODE = true` 会跳过 Pro 门禁，并让 `/api/subscription/status` 对旧版本客户端返回 `isPro: true`
- 免费模式仍有**服务端日配额**：默认每个用户每天 3 次真实分析（命中缓存不计数），由 `DAILY_ANALYSIS_QUOTA` 控制
- 订阅相关代码（RevenueCat、`/api/subscription/*`）保留但客户端入口和依赖已移除；未来恢复付费只需把 `FREE_MODE` 改为 `false` 并重新引入客户端入口
- 最终放行以服务端校验为准

## 分析管线

- 新客户端使用 `POST /api/analysis/stream`（SSE）：`meta → stage → [ocr] → header → [summary] → ingredient × N → result → done`
- 旧版 v1.2.x 仍使用 `POST /api/analysis`，服务端内部走同一套 v2 管线并返回真实记录 ID
- 一次分析只调用一次大模型；评分由 `apps/web/shared/scoring.ts` 的确定性规则计算，模型不参与打分
- 常见添加剂由 `apps/web/server/utils/rules/additives.ts` 静态规则表校正，命中后标注依据
- 已登录用户的相同配料表、同一语言、同一版本会命中 `analysis_cache`，不消耗配额。游客和带健康档案的请求绕过缓存。
- 多语言 OCR：中/英/日/韩标签优先走正则，解析不足时用一次小请求兜底提取

### 数据库

数据层直连 Postgres（不再依赖 Supabase）：

```bash
cd apps/web && node scripts/db-init.mjs   # 幂等，创建 ingredient_detective schema
```

- 连接串与 schema 由 `NUXT_DATABASE_URL` / `NUXT_DATABASE_SCHEMA` 控制
- 表结构见 `apps/web/db/schema.sql`
- **游客体验上线顺序**　先执行上面的幂等脚本创建 `guest_trials`，再更新后端，最后发布客户端。全站日用量查询会读取此表，运行账号需要该表的查询、插入、更新和删除权限。
- 生产环境把连接串指向 `127.0.0.1`，不要走公网

### 认证

- 自研邮箱密码认证：`scrypt` 哈希 + HS256 JWT（2 小时）+ 可撤销 refresh token（60 天）
- 客户端用 `Authorization: Bearer`，Web 用 httpOnly cookie
- 暂不提供邮箱验证与密码找回（未接入 SMTP）

## 端口分工

- `3000` 是生产后端默认端口（见 `apps/web/ecosystem.config.cjs`）
- 本地开发如果 `3000` 被占用，用 `--port 3100`，并把 `assets/.env` 的 `BACKEND_API_URL` 一起改掉
- Flutter Web 不要绑定后端端口
- Flutter 通过 `assets/.env` 里的 `BACKEND_API_URL` 调 Nuxt 的 `/api/*`

## 开发环境

- Flutter 3.41+ / Dart 3.11+
- Node.js **20.19+ 或 22.12+**（Nuxt 4 的要求）/ npm 10+
- Xcode（macOS 桌面版需要）
- PostgreSQL 14+
- 可选：DashScope / DeepSeek / 阿里云 OCR

## 启动步骤

### 1. 启动 Nuxt 后端

```bash
cd apps/web
npm install
npm run dev -- --port 3000 --host 0.0.0.0
```

启动后 `http://127.0.0.1:3000` 可本地访问，局域网设备通过 `http://<电脑IP>:3000` 访问。
本机若 `3000` 已被其它项目占用，改用 `--port 3100`，并同步修改 `assets/.env`。

### 2. 启动 Flutter

```bash
flutter pub get
flutter run                # 自动检测设备
flutter run -d macos       # macOS 桌面端
flutter run -d chrome      # Web
```

### 3. iOS 真机调试

iPhone 不能访问 `127.0.0.1`，需修改 `assets/.env`：

```bash
ipconfig getifaddr en0     # 获取电脑局域网 IP，如 192.168.1.248
```

```env
BACKEND_API_URL=http://192.168.1.248:3000
```

Nuxt 已用 `--host 0.0.0.0` 启动，无需额外配置。

首次运行 iOS 项目若提示 CocoaPods 未安装：

```bash
export PATH="/opt/homebrew/opt/ruby/bin:/opt/homebrew/lib/ruby/gems/4.0.0/bin:$PATH"
gem install cocoapods
cd ios && pod deintegrate && pod install && cd ..
```

## 环境变量

**Flutter** — 读取 `assets/.env`（该文件会打进 App 包，只能放公开配置）：

```env
BACKEND_API_URL=http://127.0.0.1:3000
```

**Nuxt** — 在 `apps/web/.env.runtime` 配置（从 `.env.example` 复制，**不要命名为 `.env`**）：

- `NUXT_DATABASE_URL`、`NUXT_DATABASE_SCHEMA`（默认 `ingredient_detective`）、`NUXT_DATABASE_POOL_SIZE`
- `NUXT_AUTH_JWT_SECRET`（`openssl rand -hex 32`）
- `NUXT_LLM_PROVIDER`（`deepseek` 或 `qwen`）、`NUXT_LLM_MODEL`
  - 模型名与 provider 不匹配时自动回退到默认模型：`deepseek` → `deepseek-v4-flash`，`qwen` → `qwen-plus`
  - 一个 provider 报错（如余额不足）时不会自动切换，需要改这两项后重启
- `NUXT_DASHSCOPE_API_KEY`、`NUXT_DEEPSEEK_API_KEY`
- `NUXT_CALORIE_MODEL` 可选，默认 `qwen3-vl-plus`，使用上述 DashScope 密钥识别餐食。
- `NUXT_ALIYUN_ACCESS_KEY_ID`、`NUXT_ALIYUN_ACCESS_KEY_SECRET`
- 成本护栏：`NUXT_DAILY_ANALYSIS_QUOTA`（默认 3）、`NUXT_GLOBAL_DAILY_ANALYSIS_CAP`（默认 3000）、`NUXT_ANALYSIS_RATE_LIMIT_PER_MINUTE`（默认 6）、`NUXT_QUOTA_TIMEZONE_OFFSET_MINUTES`（默认 480）

### 安卓版本更新（蒲公英）

客户端通过 `GET /api/app/latest?platform=android` 检查更新，API Key 只放在服务端：

- `NUXT_PGYER_API_KEY`、`NUXT_PGYER_APP_KEY`：配置后实时读取蒲公英上最新版本的版本号与更新说明
- 不配置时回退到静态配置：`NUXT_ANDROID_LATEST_VERSION`（默认 3.0.0）、`NUXT_ANDROID_LATEST_BUILD`、`NUXT_ANDROID_DOWNLOAD_URL`、`NUXT_ANDROID_RELEASE_NOTES`
- 结果缓存 5 分钟；iOS 侧返回 `null`，更新交给 App Store

所有服务端变量都必须带 `NUXT_` 前缀：Nitro 用它们覆盖 `runtimeConfig` 的默认值。

> 为什么是 `.env.runtime` 而不是 `.env`：Nuxt 构建时会自动加载 `.env`，并把其中的值内嵌进
> `.output`。用 `.env.runtime` 后，构建产物里没有任何密钥，可以放心打包外传。开发（`npm run dev`）
> 和 PM2 启动都会显式加载这个文件。

## 数据库初始化

```bash
cd apps/web
node scripts/db-init.mjs
```

幂等，重复执行不会丢数据。

## 自动化测试

```bash
# 后端：类型检查 + 单测
cd apps/web && npm run typecheck && npm test

# 全链路 E2E：自建临时账号，跑完自动清理
cd apps/web && npm run e2e                       # 默认 http://127.0.0.1:3100
E2E_BASE=https://i9d8.top npm run e2e            # 打线上

# Flutter：静态检查 + 单测
# 若当前 shell 设了 HTTP_PROXY/HTTPS_PROXY（例如 IDE 或代理工具注入的），
# flutter_tester 会走代理导致 "Invalid WebSocket upgrade request"，需要先清掉
flutter analyze
env -u HTTP_PROXY -u HTTPS_PROXY -u ALL_PROXY -u http_proxy -u https_proxy -u all_proxy \
  NO_PROXY='*' no_proxy='*' flutter test test
```

E2E 覆盖：注册 → 重复注册 409 → 错密码 401 → 登录 → 匿名 401 → SSE 分析 →
缓存命中（两次评分一致）→ 配额只按真实分析计数 → 历史/详情/删除 →
refresh 轮换后旧 token 失效 → 注销账号 → 注销后登录 401。

默认配料表可能命中已有缓存，日志会提示「未验证真实模型调用」；换一组没跑过的配料即可验证完整链路：
`E2E_INGREDIENTS='...' npm run e2e`。

## 发布

### iOS 发布到 App Store

#### 1. 确保 iPhone-only（不需要 iPad 截屏）

修改 `ios/Runner.xcodeproj/project.pbxproj`，所有 `TARGETED_DEVICE_FAMILY` 设置为 `"1"`：

```
TARGETED_DEVICE_FAMILY = "1";
```

删除 `ios/Runner/Info.plist` 中的 `UISupportedInterfaceOrientations~ipad` 整个 key。

> 只改 TARGETED_DEVICE_FAMILY 不够，Info.plist 里的 `~ipad` 键也会让 App Store Connect 认为支持 iPad，要求上传 iPad 截屏。

#### 2. 构建 IPA

```bash
flutter build ipa
```

输出：`build/ios/ipa/配料侦探.ipa`

#### 3. 上传到 App Store Connect

**方式 A：Apple ID + 应用专用密码**（推荐，简单直接）

先去 [appleid.apple.com](https://appleid.apple.com) → 安全 → App 专用密码，生成一个密码。

```bash
xcrun altool --upload-app --type ios \
  -f build/ios/ipa/*.ipa \
  -u <Apple ID 邮箱> \
  -p <应用专用密码>
```

**方式 B：API 密钥**

需在 [App Store Connect → 集成 → API](https://appstoreconnect.apple.com/access/integrations/api) 生成密钥，下载 `.p8` 文件放到 `~/.appstoreconnect/private_keys/AuthKey_<KEY_ID>.p8`。

```bash
xcrun altool --upload-app --type ios \
  -f build/ios/ipa/*.ipa \
  --apiKey <KEY_ID> \
  --apiIssuer <ISSUER_ID>
```

> 注意：API 密钥容易因过期、权限不足（需 App Manager）等原因认证失败。普通密码 + 应用专用密码更稳定。

#### 4. App Store Connect 填写清单

上传后需在网页端完成以下项目才能提交审核：

| 项目 | 位置 | 说明 |
|------|------|------|
| 版权信息 | App 信息 | 如 `Copyright © 2026 Bo Zhou` |
| 年龄分级 | App 信息 → 年龄分级 | 按提示回答问题 |
| 隐私政策 URL | App 隐私 | `https://i9d8.top/privacy-policy` |
| App 隐私 | App 隐私 | 填数据收集情况说明 |
| 定价 | 定价与分销 | 免费选 0 元 |
| iPhone 截屏 | 准备提交 | 6.7 寸 + 6.5 寸或5.5寸，共 2 套 |

### Android 发布

```bash
flutter build apk --release     # APK，输出 build/app/outputs/flutter-apk/
flutter build appbundle --release # AAB，输出 build/app/outputs/bundle/
```

APK 上传国内应用商店，AAB 上传 Google Play。

### ICP 备案信息

- 备案号：`鲁ICP备2026019011号-2A`
- 显示位置：登录页底部、个人资料页「备案信息」
- 链接：https://beian.miit.gov.cn/

## 常见问题

**macOS 桌面版登录失败、所有请求都报网络错误** → 检查 `macos/Runner/*.entitlements` 是否有
`com.apple.security.network.client`。macOS 沙箱默认只允许监听（`network.server`），
没有这一项时 App 发起的任何出站请求都会被系统拒绝，且不会提示具体原因。

**iPhone 连不上后端** → Nuxt 启动是否用了 `--host 0.0.0.0`？`assets/.env` 是否指向电脑局域网 IP？
iOS 的 ATS 默认禁止明文 HTTP，`Info.plist` 里的 `NSAllowsLocalNetworking` 负责放行局域网地址。

**Android 真机连不上后端** → Android 9+ 默认禁止明文 HTTP，`android/app/src/debug/` 下的
`network_security_config.xml` 只在调试包放行，正式包仍强制 HTTPS。

**Flutter Web 分析接口失败** → 确认 Nuxt 在 `3000` 运行，Flutter Web 没有绑定 `3000`。

**macOS 桌面版启动失败，找不到 `xcodebuild`** → 需要完整 Xcode 环境。

## 版本

- **1.3.0** (2026-11-14) — 分析管线 v2：SSE 流式输出、单次模型调用、结构化配料、确定性评分、添加剂规则表、配料表缓存、服务端日配额、多语言 OCR 兜底；移除客户端订阅依赖；脱离 Supabase，改为自研认证 + 直连 Postgres；修复拍照上传因未声明 MIME 被服务端拒绝（`unsupported_image_type`）
- **1.2.0** (2026-11-14) — 取消付费墙：所有登录用户免费使用全部分析功能，移除客户端 Pro 入口（订阅代码保留）
- **1.1.0** (2026-06-11) — 国际化：支持中文、英文、日文、韩文 4 种语言，PC 端和 Flutter 端均可切换
- **1.0.0** (2026-03-24) — 首个发布版本，拍照识别 + AI 分析 + 健康评分 + 历史记录

## 项目结构

```text
.
├── apps/web/          # Nuxt 后端与 Web 管理后台
├── assets/            # Flutter 静态资源和本地环境变量
├── lib/               # Flutter 应用代码
├── android/
├── ios/
├── macos/
├── windows/
└── linux/
```

## 拍照估算热量

先在目标后端环境的 `apps/web` 目录执行 `node scripts/db-init.mjs` 创建 `calorie_results`，再启动或更新服务。配料分析和热量估算共用额度，两者查询用量时都需要这张表。

测试时可用 `flutter run -d macos --dart-define=BACKEND_API_URL=http://127.0.0.1:3100` 连接运行在本机 3100 端口的后端。真机测试请将设备参数换为 iPhone 的设备 ID，地址换为手机可访问且已更新的 HTTPS 后端。省略参数时客户端使用 .env 中的地址。

在餐食模式选图或拍照，确认后才会向 `POST /api/calories/analyze` 上传。每次成功估算消耗一次额度。调整克数、切换份量和移除食物均在本地计算，修改后的分量按账号自动保存到历史记录，不重复扣费。更新服务前再次执行 db-init.mjs 添加 portions 和 deleted_at 字段。
