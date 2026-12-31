import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

import '../config/api_config.dart';
import '../models/analysis_event.dart';
import '../utils/image_media_type.dart';
import 'auth_service.dart';
import 'backend_api_service.dart'
    show ApiException, ForbiddenException, UnauthorizedException;
import 'guest_trial.dart';
import 'locale_provider.dart';
import 'sse_decoder.dart';

const Duration _connectTimeout = Duration(seconds: 30);
const Duration _idleTimeout = Duration(seconds: 90);

/// 通过 SSE 发起流式分析。
///
/// 事件顺序：meta → stage → [ocr] → header → [summary] → ingredient × N → result → done
class AnalysisStreamClient {
  final AuthService _authService = AuthService();

  Stream<AnalysisEvent> analyze({
    GuestTrial? trial,
    XFile? image,
    String? ingredientsText,
    String? productName,
    Map<String, dynamic>? healthProfile,
  }) async* {
    if (!ApiConfig.isBackendConfigured) {
      throw Exception('BACKEND_API_URL 未配置');
    }

    final client = http.Client();

    try {
      final imageBytes = image == null ? null : await image.readAsBytes();
      final imageName = image?.name ?? 'image.jpg';

      Future<http.StreamedResponse> open(String authorization) {
        final request = http.MultipartRequest(
          'POST',
          _buildUri('/api/analysis/stream'),
        );

        request.headers['Authorization'] = authorization;
        request.headers.addAll(_langHeader());
        request.headers['Accept'] = 'text/event-stream';

        if (productName != null && productName.trim().isNotEmpty) {
          request.fields['productName'] = productName.trim();
        }
        if (ingredientsText != null && ingredientsText.trim().isNotEmpty) {
          request.fields['ingredientsText'] = ingredientsText.trim();
        }
        if (trial == null &&
            healthProfile != null &&
            healthProfile.isNotEmpty) {
          request.fields['userHealthProfile'] = jsonEncode(healthProfile);
        }
        if (imageBytes != null) {
          request.files.add(
            http.MultipartFile.fromBytes(
              'image',
              imageBytes,
              filename: imageName,
              // 不传 contentType 时默认是 application/octet-stream，
              // 服务端会以 unsupported_image_type 拒绝。
              contentType: sniffImageMediaType(imageBytes, filename: imageName),
            ),
          );
        }

        return client.send(request).timeout(_connectTimeout);
      }

      http.StreamedResponse streamed;
      if (trial != null) {
        streamed = await open(await trial.authorization());
      } else {
        final session = await _authService.getValidSession();
        if (session == null || session.accessToken.isEmpty) {
          throw UnauthorizedException('当前未登录，请重新登录后再试');
        }
        streamed = await open('Bearer ${session.accessToken}');
        if (streamed.statusCode == 401) {
          await streamed.stream.drain<void>();
          final renewed = await _authService.getValidSession(
            forceRefresh: true,
          );
          if (renewed == null) throw UnauthorizedException('登录已失效，请重新登录');
          streamed = await open('Bearer ${renewed.accessToken}');
        }
      }

      if (streamed.statusCode < 200 || streamed.statusCode >= 300) {
        final body = await streamed.stream.bytesToString();
        _throwFromResponse(streamed.statusCode, body);
      }

      await for (final event in _events(streamed)) {
        if (trial != null &&
            (event is AnalysisResultEvent ||
                event is AnalysisErrorEvent &&
                    event.code == GuestTrial.usedCode)) {
          await trial.markUsed();
        }
        yield event;
      }
    } finally {
      client.close();
    }
  }

  Stream<AnalysisEvent> _events(http.StreamedResponse streamed) async* {
    final decoder = SseDecoder();
    await for (final chunk
        in streamed.stream.transform(utf8.decoder).timeout(_idleTimeout)) {
      for (final frame in decoder.add(chunk)) {
        final event = decodeAnalysisEvent(frame);
        if (event != null) {
          yield event;
        }
      }
    }

    final tail = decoder.flush();
    if (tail != null) {
      final event = decodeAnalysisEvent(tail);
      if (event != null) {
        yield event;
      }
    }
  }

  Uri _buildUri(String path) {
    final baseUri = Uri.parse(ApiConfig.backendApiUrl);
    final normalizedPath = path.startsWith('/') ? path : '/$path';
    return baseUri.replace(
      path: '${baseUri.path}$normalizedPath'.replaceAll('//', '/'),
    );
  }

  Map<String, String> _langHeader() {
    try {
      final locale = LocaleProvider.instance.currentLocale;
      return {'Accept-Language': LocaleProvider.requestTag(locale)};
    } catch (_) {
      return {'Accept-Language': 'zh'};
    }
  }

  Never _throwFromResponse(int statusCode, String body) {
    Map<String, dynamic> payload = const {};
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map) {
        payload = Map<String, dynamic>.from(decoded);
      }
    } catch (_) {
      // 非 JSON 错误体
    }

    final code = payload['statusMessage']?.toString() ?? '';
    final dataRaw = payload['data'];
    final data = dataRaw is Map ? Map<String, dynamic>.from(dataRaw) : null;

    if (statusCode == 401) {
      throw UnauthorizedException(code.isEmpty ? '登录已失效，请重新登录' : code);
    }
    if (statusCode == 403) {
      throw ForbiddenException(code.isEmpty ? '当前账号暂无权限执行该操作' : code);
    }

    throw ApiException(
      statusCode: statusCode,
      code: code,
      message: code.isNotEmpty ? code : '分析失败',
      data: data,
    );
  }
}

AnalysisEvent? decodeAnalysisEvent(SseFrame frame) {
  if (frame.data.isEmpty) {
    if (frame.event == 'done') {
      return const AnalysisDoneEvent();
    }
    return null;
  }

  Map<String, dynamic> payload;
  try {
    final decoded = jsonDecode(frame.data);
    if (decoded is! Map) {
      return null;
    }
    payload = Map<String, dynamic>.from(decoded);
  } catch (_) {
    return null;
  }

  switch (frame.event) {
    case 'meta':
      return AnalysisMetaEvent.fromMap(payload);
    case 'stage':
      return AnalysisStageEvent.fromMap(payload);
    case 'ocr':
      return AnalysisOcrEvent.fromMap(payload);
    case 'header':
      return AnalysisHeaderEvent.fromMap(payload);
    case 'summary':
      return AnalysisSummaryEvent.fromMap(payload);
    case 'ingredient':
      return AnalysisIngredientEvent.fromMap(payload);
    case 'result':
      return AnalysisResultEvent.fromMap(payload);
    case 'error':
      return AnalysisErrorEvent.fromMap(payload);
    case 'done':
      return const AnalysisDoneEvent();
    default:
      return null;
  }
}
