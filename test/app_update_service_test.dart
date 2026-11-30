import 'package:flutter_test/flutter_test.dart';
import 'package:ingredient_detective/services/app_update_service.dart';

void main() {
  group('isNewerVersion', () {
    test('major/minor/patch 递增都能识别', () {
      expect(isNewerVersion('3.0.1', '3.0.0'), isTrue);
      expect(isNewerVersion('3.1.0', '3.0.9'), isTrue);
      expect(isNewerVersion('4.0.0', '3.9.9'), isTrue);
    });

    test('同版本不算更新', () {
      expect(isNewerVersion('3.0.0', '3.0.0'), isFalse);
    });

    test('旧版本不算更新', () {
      expect(isNewerVersion('2.9.9', '3.0.0'), isFalse);
    });

    test('段数不同时缺失段按 0 处理', () {
      expect(isNewerVersion('3.0.1', '3'), isTrue);
      expect(isNewerVersion('3.0', '3.0.0'), isFalse);
      expect(isNewerVersion('3.0.0', '3.0'), isFalse);
    });

    test('忽略预发布后缀', () {
      expect(isNewerVersion('3.0.1-beta.2', '3.0.0'), isTrue);
      expect(isNewerVersion('3.0.0+build7', '3.0.0'), isFalse);
    });

    test('空或非法版本返回 false', () {
      expect(isNewerVersion('', '3.0.0'), isFalse);
      expect(isNewerVersion('abc', '3.0.0'), isFalse);
    });
  });

  group('AppUpdateInfo', () {
    test('解析服务端字段', () {
      final info = AppUpdateInfo.fromMap({
        'version': '3.1.0',
        'buildNumber': 6,
        'downloadUrl': 'https://www.pgyer.com/peiliaozhentan',
        'releaseNotes': '修复若干问题',
      });

      expect(info.version, '3.1.0');
      expect(info.buildNumber, 6);
      expect(info.downloadUrl, 'https://www.pgyer.com/peiliaozhentan');
      expect(info.releaseNotes, '修复若干问题');
    });

    test('缺少构建号时为 null', () {
      final info = AppUpdateInfo.fromMap({
        'version': '3.1.0',
        'downloadUrl': 'https://example.com/app.apk',
      });

      expect(info.buildNumber, isNull);
      expect(info.releaseNotes, '');
      expect(info.apkUrl, isNull);
      expect(info.canInstallInApp, isFalse);
    });

    test('解析 APK 直链与文件大小', () {
      final info = AppUpdateInfo.fromMap({
        'version': '3.1.0',
        'downloadUrl': 'https://www.pgyer.com/peiliaozhentan',
        'apkUrl': 'https://www.pgyer.com/app/installUpdate/abc',
        'fileSize': 59262386,
      });

      expect(info.canInstallInApp, isTrue);
      expect(info.fileSize, 59262386);
    });
  });
}
