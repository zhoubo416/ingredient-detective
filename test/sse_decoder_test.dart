import 'package:flutter_test/flutter_test.dart';
import 'package:ingredient_detective/services/sse_decoder.dart';

void main() {
  test('waits for the frame terminator across chunks', () {
    final decoder = SseDecoder();

    expect(decoder.add('event: meta\ndata: {"a":1}'), isEmpty);

    final frames = decoder.add('\n\n');
    expect(frames, hasLength(1));
    expect(frames.first.event, 'meta');
    expect(frames.first.data, '{"a":1}');
  });

  test('parses multiple frames in one chunk', () {
    final decoder = SseDecoder();
    final frames = decoder.add(
      'event: stage\ndata: {"stage":"parsing"}\n\n'
      'event: header\ndata: {"foodName":"酸奶"}\n\n',
    );

    expect(frames, hasLength(2));
    expect(frames[0].event, 'stage');
    expect(frames[1].data, '{"foodName":"酸奶"}');
  });

  test('handles CRLF line endings', () {
    final decoder = SseDecoder();
    final frames = decoder.add('event: done\r\ndata: {}\r\n\r\n');

    expect(frames, hasLength(1));
    expect(frames.first.event, 'done');
    expect(frames.first.data, '{}');
  });

  test('joins multi-line data and ignores comments', () {
    final decoder = SseDecoder();
    final frames = decoder.add(
      ': ping\nevent: result\ndata: line1\ndata: line2\n\n',
    );

    expect(frames, hasLength(1));
    expect(frames.first.data, 'line1\nline2');
  });

  test('flush returns a trailing frame without terminator', () {
    final decoder = SseDecoder();
    expect(decoder.add('event: done'), isEmpty);

    final frame = decoder.flush();
    expect(frame, isNotNull);
    expect(frame!.event, 'done');
  });
}
