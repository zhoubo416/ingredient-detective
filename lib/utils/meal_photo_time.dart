import 'dart:typed_data';

import 'package:exif/exif.dart';

/// Use the capture tag only. File timestamps and EXIF DateTime may reflect a copy or edit.
Future<DateTime?> mealPhotoTime(Uint8List bytes) async {
  try {
    final tags = await readExifFromBytes(bytes, details: false);
    return parseMealPhotoTime(
      tags['EXIF DateTimeOriginal']?.printable,
      tags['EXIF OffsetTimeOriginal']?.printable,
    );
  } catch (_) {
    // Missing or damaged metadata must not block a usable photo.
    return null;
  }
}

DateTime? parseMealPhotoTime(String? stamp, String? offset) {
  final match = RegExp(
    r'^(\d{4}):(\d{2}):(\d{2}) (\d{2}):(\d{2}):(\d{2})$',
  ).firstMatch(stamp?.trim() ?? '');
  if (match == null) return null;
  final iso =
      '${match[1]}-${match[2]}-${match[3]}T${match[4]}:${match[5]}:${match[6]}';
  final wall = DateTime.tryParse('${iso}Z');
  if (wall == null || !wall.toIso8601String().startsWith(iso)) return null;
  final zone = offset?.trim() ?? '';
  if (zone.isNotEmpty &&
      !RegExp(r'^[+-](?:0\d|1[0-3]):[0-5]\d$|^[+-]14:00$').hasMatch(zone)) {
    return null;
  }
  final local = DateTime.tryParse('$iso$zone')?.toLocal();
  if (local == null || local.year < 2000 || local.isAfter(DateTime.now())) {
    return null;
  }
  return local;
}
