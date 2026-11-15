import 'dart:typed_data';

import 'package:http_parser/http_parser.dart';

/// 推断上传图片的 MIME 类型。
///
/// 必须显式传给 `MultipartFile`：`package:http` 在不指定时默认填
/// `application/octet-stream`，服务端会以 `unsupported_image_type` 拒绝。
///
/// 优先看文件头（magic bytes），因为 `image_picker` 返回的文件名不一定带扩展名，
/// 扩展名也可能与实际编码不符（例如 iOS 相册里的 HEIC 被重编码为 JPEG）。
MediaType sniffImageMediaType(Uint8List bytes, {String? filename}) {
  final detected = _fromMagicBytes(bytes);
  if (detected != null) return detected;

  final byName = _fromFilename(filename);
  if (byName != null) return byName;

  // 兜底：后端只接受图片类型，这里给最常见的编码。
  return MediaType('image', 'jpeg');
}

MediaType? _fromMagicBytes(Uint8List bytes) {
  if (bytes.length >= 3 &&
      bytes[0] == 0xFF &&
      bytes[1] == 0xD8 &&
      bytes[2] == 0xFF) {
    return MediaType('image', 'jpeg');
  }

  if (bytes.length >= 8 &&
      bytes[0] == 0x89 &&
      bytes[1] == 0x50 &&
      bytes[2] == 0x4E &&
      bytes[3] == 0x47 &&
      bytes[4] == 0x0D &&
      bytes[5] == 0x0A &&
      bytes[6] == 0x1A &&
      bytes[7] == 0x0A) {
    return MediaType('image', 'png');
  }

  // RIFF....WEBP
  if (bytes.length >= 12 &&
      bytes[0] == 0x52 &&
      bytes[1] == 0x49 &&
      bytes[2] == 0x46 &&
      bytes[3] == 0x46 &&
      bytes[8] == 0x57 &&
      bytes[9] == 0x45 &&
      bytes[10] == 0x42 &&
      bytes[11] == 0x50) {
    return MediaType('image', 'webp');
  }

  // ....ftypheic / heix / heif / mif1 / msf1（从第 4 字节开始的 ftyp box）
  if (bytes.length >= 12 &&
      bytes[4] == 0x66 &&
      bytes[5] == 0x74 &&
      bytes[6] == 0x79 &&
      bytes[7] == 0x70) {
    final brand = String.fromCharCodes(bytes.sublist(8, 12)).toLowerCase();
    switch (brand) {
      case 'heic':
      case 'heix':
      case 'heim':
      case 'heis':
        return MediaType('image', 'heic');
      case 'heif':
      case 'mif1':
      case 'msf1':
        return MediaType('image', 'heif');
      case 'avif':
        return MediaType('image', 'avif');
    }
  }

  return null;
}

MediaType? _fromFilename(String? filename) {
  if (filename == null) return null;
  final lower = filename.toLowerCase();
  if (lower.endsWith('.jpg') || lower.endsWith('.jpeg')) {
    return MediaType('image', 'jpeg');
  }
  if (lower.endsWith('.png')) return MediaType('image', 'png');
  if (lower.endsWith('.webp')) return MediaType('image', 'webp');
  if (lower.endsWith('.heic')) return MediaType('image', 'heic');
  if (lower.endsWith('.heif')) return MediaType('image', 'heif');
  return null;
}
