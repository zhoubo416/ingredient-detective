// Accept local decimal separators and digits for decimal text fields.
String normalizeDecimalInput(String raw) => raw
    .trim()
    .replaceAll(RegExp('[,٫]'), '.')
    .replaceAllMapped(RegExp('[٠-٩۰-۹०-९๐-๙]'), (match) {
      final digit = match[0]!.codeUnitAt(0);
      for (final zero in [0x0660, 0x06f0, 0x0966, 0x0e50]) {
        if (digit >= zero && digit <= zero + 9) {
          return (digit - zero).toString();
        }
      }
      return match[0]!;
    });
