import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:ingredient_detective/utils/image_media_type.dart';

Uint8List _bytes(List<int> head) => Uint8List.fromList(head);

void main() {
  group('sniffImageMediaType', () {
    test('识别 JPEG 文件头', () {
      final type = sniffImageMediaType(_bytes([0xFF, 0xD8, 0xFF, 0xE0, 0x00, 0x10]));
      expect(type.mimeType, 'image/jpeg');
    });

    test('识别 PNG 文件头', () {
      final type = sniffImageMediaType(
        _bytes([0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00]),
      );
      expect(type.mimeType, 'image/png');
    });

    test('识别 WEBP 文件头', () {
      final bytes = Uint8List(16)
        ..setAll(0, [0x52, 0x49, 0x46, 0x46])
        ..setAll(8, [0x57, 0x45, 0x42, 0x50]);
      expect(sniffImageMediaType(bytes).mimeType, 'image/webp');
    });

    test('识别 HEIC 品牌', () {
      final bytes = Uint8List(16)
        ..setAll(4, [0x66, 0x74, 0x79, 0x70])
        ..setAll(8, 'heic'.codeUnits);
      expect(sniffImageMediaType(bytes).mimeType, 'image/heic');
    });

    test('文件头未知时按扩展名推断', () {
      final unknown = _bytes([0x00, 0x01, 0x02, 0x03]);
      expect(sniffImageMediaType(unknown, filename: 'shot.PNG').mimeType, 'image/png');
      expect(sniffImageMediaType(unknown, filename: 'a.heic').mimeType, 'image/heic');
    });

    test('都不认识时兜底为 JPEG，绝不返回 octet-stream', () {
      final type = sniffImageMediaType(_bytes([0x00, 0x01]), filename: 'mystery');
      expect(type.mimeType, 'image/jpeg');
      expect(type.mimeType, isNot('application/octet-stream'));
    });

    test('文件头优先于扩展名（iOS 相册 HEIC 被重编码为 JPEG）', () {
      final jpeg = _bytes([0xFF, 0xD8, 0xFF, 0xE0]);
      expect(sniffImageMediaType(jpeg, filename: 'photo.heic').mimeType, 'image/jpeg');
    });
  });
}
