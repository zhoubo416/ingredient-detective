/// 最小 SSE 解析器：按 `\n\n` 分帧，兼容 `\r\n`、注释行与多行 data。
class SseFrame {
  final String? event;
  final String data;

  SseFrame({required this.event, required this.data});
}

class SseDecoder {
  String _buffer = '';

  List<SseFrame> add(String chunk) {
    _buffer += chunk.replaceAll('\r\n', '\n');
    final frames = <SseFrame>[];

    while (true) {
      final index = _buffer.indexOf('\n\n');
      if (index < 0) {
        break;
      }
      final raw = _buffer.substring(0, index);
      _buffer = _buffer.substring(index + 2);
      final frame = _parse(raw);
      if (frame != null) {
        frames.add(frame);
      }
    }

    return frames;
  }

  SseFrame? flush() {
    final rest = _buffer.trim();
    _buffer = '';
    if (rest.isEmpty) {
      return null;
    }
    return _parse(rest);
  }

  SseFrame? _parse(String raw) {
    String? event;
    final dataLines = <String>[];

    for (final line in raw.split('\n')) {
      if (line.isEmpty || line.startsWith(':')) {
        continue;
      }

      final colon = line.indexOf(':');
      final field = colon == -1 ? line : line.substring(0, colon);
      var value = colon == -1 ? '' : line.substring(colon + 1);
      if (value.startsWith(' ')) {
        value = value.substring(1);
      }

      if (field == 'event') {
        event = value;
      } else if (field == 'data') {
        dataLines.add(value);
      }
    }

    if (event == null && dataLines.isEmpty) {
      return null;
    }

    return SseFrame(event: event, data: dataLines.join('\n'));
  }
}
