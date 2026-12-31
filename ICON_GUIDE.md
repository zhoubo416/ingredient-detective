# 配料侦探图标

主图是 `assets/app_icon_1024.png`，使用 1024 × 1024 的不透明 PNG。海军蓝背景铺满画布，白色包装上叠加蜜橙色放大镜。保留四角的底色，让系统按设备裁切。

## 更新图标

在 macOS 上替换主图后，从项目根目录运行以下命令。`flutter_launcher_icons.yaml` 管理 Android、iOS、macOS、Windows 和 Flutter Web 的桌面图标。

```sh
flutter pub get
dart run flutter_launcher_icons

# 应用内 Logo 和 Android 启动页共用 384 像素的图案。
res=android/app/src/main/res
src=assets/app_icon_1024.png
sips -z 384 384 "$src" --out assets/app_logo.png
cp assets/app_logo.png "$res/drawable-xxxhdpi/launch_logo.png"
for dir in "$res"/mipmap-*dpi; do
  cp "$dir/ic_launcher.png" "$dir/ic_launcher_round.png"
done

# iOS 启动页的图标为 96 点。
launch=ios/Runner/Assets.xcassets/LaunchImage.imageset
cp "$res/mipmap-xhdpi/ic_launcher.png" "$launch/LaunchImage.png"
cp web/icons/Icon-192.png "$launch/LaunchImage@2x.png"
sips -z 288 288 "$src" --out "$launch/LaunchImage@3x.png"

# 同步网站导航、浏览器标签和主屏幕图标。
site=apps/web/public
cp web/favicon.png "$site/favicon-16x16.png"
cp macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_32.png "$site/favicon-32x32.png"
cp ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-60x60@3x.png "$site/apple-touch-icon.png"
for size in 192 512; do
  cp "web/icons/Icon-$size.png" "$site/android-chrome-${size}x${size}.png"
done
```

## 检查显示效果

- 核对生成后的文件变更，特别是 Xcode 项目的构建设置和 Web 清单中原有的应用名称与描述。
- Android 8 及以上通过 `mipmap-anydpi-v26/ic_launcher.xml` 使用自适应图标，检查圆形裁切时放大镜手柄是否完整。
- 冷启动时，检查原生启动页与 Flutter 启动页的浅色背景和居中图标是否对齐。
- 检查小尺寸的浏览器图标、首页标题栏和登录页，确认包装与放大镜仍清晰可辨。
