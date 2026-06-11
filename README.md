# 配料侦探

配料侦探包含两套应用：

- Flutter 客户端：根目录，负责移动端 / Web 客户端界面
- Nuxt 后端与管理后台：[apps/web](apps/web)，负责登录、OCR、AI 分析、历史记录接口和 Web 后台

## 权限

- `Pro` 会员可使用拍照分析、相册上传分析、手动输入配料分析
- 非 `Pro` 用户可使用登录、个人资料、历史记录等非分析功能
- 订阅状态由 Nuxt 后端管理（`/api/subscription/status`、`/api/subscription/sync`）
- 最终放行以服务端校验为准

## 端口分工

- `3000` 固定给 Nuxt 后端
- Flutter Web 不要绑定 `3000`
- Flutter 通过 `assets/.env` 里的 `BACKEND_API_URL` 调 Nuxt 的 `/api/*`

## 开发环境

- Flutter 3.41+ / Dart 3.11+
- Node.js 20+ / npm 10+
- Xcode（macOS 桌面版需要）
- Supabase 项目
- 可选：DashScope / DeepSeek / 阿里云 OCR

## 启动步骤

### 1. 启动 Nuxt 后端

```bash
cd apps/web
npm install
npm run dev -- --port 3000 --host 0.0.0.0
```

启动后 `http://127.0.0.1:3000` 可本地访问，局域网设备通过 `http://<电脑IP>:3000` 访问。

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

**Flutter** — 读取 `assets/.env`：

```env
BACKEND_API_URL=http://127.0.0.1:3000
SUPABASE_URL=...
SUPABASE_ANON_KEY=...
REVENUECAT_API_KEY=
```

**Nuxt** — 在 `apps/web/.env` 配置：

- `NUXT_PUBLIC_SUPABASE_URL`、`NUXT_PUBLIC_SUPABASE_ANON_KEY`
- `SUPABASE_SERVICE_ROLE_KEY`
- `LLM_PROVIDER`、`LLM_MODEL`
- `DASHSCOPE_API_KEY`、`DEEPSEEK_API_KEY`
- `ALIYUN_ACCESS_KEY_ID`、`ALIYUN_ACCESS_KEY_SECRET`

## Supabase 初始化

1. SQL Editor 执行 [schema.sql](apps/web/supabase/schema.sql)
2. Authentication → URL Configuration 添加：
   - `http://127.0.0.1:3000/auth/confirm`
   - `http://127.0.0.1:3000/auth/reset-password`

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

**iPhone 连不上后端** → Nuxt 启动是否用了 `--host 0.0.0.0`？`assets/.env` 是否指向电脑局域网 IP？

**Flutter Web 分析接口失败** → 确认 Nuxt 在 `3000` 运行，Flutter Web 没有绑定 `3000`。

**macOS 桌面版启动失败，找不到 `xcodebuild`** → 需要完整 Xcode 环境。

## 版本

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
