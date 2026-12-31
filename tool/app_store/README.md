# 配料侦探商店素材

在仓库根目录运行下面两条命令。生成工具使用 macOS 自带字体和本机 Flutter SDK，要求 android/local.properties 中已设置 flutter.sdk。截图测试依赖注入的示例数据，网络请求只会到测试客户端。

```sh
flutter test --no-pub tool/app_store/test/capture_test.dart
bash tool/app_store/package.sh
```

可在第一条命令末尾加 `--dart-define=STORE_LANGS=en-US,ja,zh-Hant` 仅重绘部分语言。完整打包需要 23 种语言的两种尺寸 PNG 全部到齐。

- `screens.psv` 保存每种语言的六张图标题和示例食品内容。分隔符为竖线，标题中的斜线表示分行。
- `metadata.psv` 保存商店名称、副标题和关键词。日语名称按指定原文保留。
- `screenshots/store-p0/upload/index.html` 可在本地选择语言和尺寸预览成品。与同级 screenshots 文件夹一起使用。
- `screenshots/store-p0/upload/metadata/` 按商店地区代码存放每个字段。与商店中的已有内容比对后再更新。
- `screenshots/store-p0/upload/screenshots/` 每种语言有两个尺寸，各六张。按尺寸前缀分别选取一组上传，编号 01 到 06。图片使用真实 Flutter 界面、演示数据以及单独渲染的展示框和标题。
- `screenshots/store-p0/IngredientDetective-AppStore.zip` 包含预览、文案和 JPEG，解压后使用。

此流程只在本地运行，不提交审核。页面和图片保留在项目已忽略的 screenshots 目录内。
