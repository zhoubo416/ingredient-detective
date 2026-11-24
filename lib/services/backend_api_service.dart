import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

import '../config/api_config.dart';
import '../models/analysis_history_item.dart';
import '../models/usage_status.dart';
import '../utils/image_media_type.dart';
import 'auth_service.dart';
import 'locale_provider.dart';

const Duration _ocrTimeout = Duration(seconds: 60);
const Duration _lightTimeout = Duration(seconds: 20);

/// 统一的接口异常：保留状态码与服务端错误码，便于 UI 本地化。
class ApiException implements Exception {
  final int statusCode;
  final String code;
  final String message;
  final Map<String, dynamic>? data;

  ApiException({
    required this.statusCode,
    required this.code,
    required this.message,
    this.data,
  });

  Map<String, dynamic>? get quota {
    final value = data?['quota'];
    return value is Map ? Map<String, dynamic>.from(value) : null;
  }

  @override
  String toString() => message;
}

class BackendApiService {
  static final BackendApiService _instance = BackendApiService._internal();

  factory BackendApiService() => _instance;

  BackendApiService._internal();

  final AuthService _authService = AuthService();

  Map<String, String> _langHeader() {
    try {
      final locale = LocaleProvider.instance.currentLocale;
      return {'Accept-Language': locale.toLanguageTag()};
    } catch (_) {
      return {'Accept-Language': 'zh'};
    }
  }

  Uri _buildUri(String path, [Map<String, String>? queryParameters]) {
    final baseUri = Uri.parse(ApiConfig.backendApiUrl);
    final normalizedPath = path.startsWith('/') ? path : '/$path';

    return baseUri.replace(
      path: '${baseUri.path}$normalizedPath'.replaceAll('//', '/'),
      queryParameters: queryParameters,
    );
  }

  Future<Map<String, String>> _authorizedHeaders() async {
    final session = await _authService.getValidSession();
    final token = session?.accessToken;

    if (token == null || token.isEmpty) {
      throw UnauthorizedException('当前未登录，请重新登录后再试');
    }

    return {'Authorization': 'Bearer $token'};
  }

  /// 带鉴权的请求：服务端判定 token 失效时，用 refresh token 续期后重试一次。
  ///
  /// 本地只看得到过期时间，服务端换密钥、账号被注销等情况下 token 会提前失效，
  /// 不重试就会让用户无谓地重新登录。
  Future<http.Response> _sendAuthorized(
    Future<http.Response> Function(Map<String, String> authHeaders) send,
  ) async {
    final session = await _authService.getValidSession();
    if (session == null || session.accessToken.isEmpty) {
      throw UnauthorizedException('当前未登录，请重新登录后再试');
    }

    final response = await send({
      'Authorization': 'Bearer ${session.accessToken}',
    });
    if (response.statusCode != 401) {
      return response;
    }

    final renewed = await _authService.getValidSession(forceRefresh: true);
    if (renewed == null) {
      return response;
    }

    return send({'Authorization': 'Bearer ${renewed.accessToken}'});
  }

  /// 先解析响应体再判断状态码：网关返回 HTML 时也能给出可读错误。
  Map<String, dynamic> _decodeBody(http.Response response) {
    if (response.body.isEmpty) {
      return const {};
    }

    try {
      final decoded = jsonDecode(response.body);
      return decoded is Map ? Map<String, dynamic>.from(decoded) : const {};
    } catch (_) {
      final text = response.body.trim();
      return {
        'statusMessage': text.length > 200 ? '${text.substring(0, 200)}…' : text,
      };
    }
  }

  Never _throwForResponse(http.Response response, String fallbackMessage) {
    final payload = _decodeBody(response);
    final code = payload['statusMessage']?.toString() ?? '';
    final dataRaw = payload['data'];
    final data = dataRaw is Map ? Map<String, dynamic>.from(dataRaw) : null;

    if (response.statusCode == 401) {
      throw UnauthorizedException(code.isEmpty ? '登录已失效，请重新登录' : code);
    }
    if (response.statusCode == 403) {
      throw ForbiddenException(code.isEmpty ? '当前账号暂无权限执行该操作' : code);
    }

    throw ApiException(
      statusCode: response.statusCode,
      code: code,
      message: code.isNotEmpty ? code : fallbackMessage,
      data: data,
    );
  }

  /// OCR 识别图片中的配料文字，返回原始文本供用户编辑确认。
  Future<OcrResult> ocrImage(XFile image) async {
    if (!ApiConfig.isBackendConfigured) {
      throw Exception('BACKEND_API_URL 未配置');
    }

    final request = http.MultipartRequest('POST', _buildUri('/api/ocr'));

    request.headers.addAll(await _authorizedHeaders());
    request.headers.addAll(_langHeader());

    final bytes = await image.readAsBytes();
    request.files.add(
      http.MultipartFile.fromBytes(
        'image',
        bytes,
        filename: image.name,
        // 不传 contentType 时默认是 application/octet-stream，
        // 服务端会以 unsupported_image_type 拒绝。
        contentType: sniffImageMediaType(bytes, filename: image.name),
      ),
    );

    final streamedResponse = await request.send().timeout(_ocrTimeout);
    final response = await http.Response.fromStream(
      streamedResponse,
    ).timeout(_ocrTimeout);

    if (response.statusCode < 200 || response.statusCode >= 300) {
      _throwForResponse(response, 'OCR 识别失败');
    }

    return OcrResult.fromMap(_decodeBody(response));
  }

  Future<List<AnalysisHistoryItem>> fetchHistory({int limit = 30}) async {
    if (!ApiConfig.isBackendConfigured) {
      throw Exception('BACKEND_API_URL 未配置');
    }

    final uri = _buildUri('/api/history', {'limit': '$limit'});
    debugPrint('[fetchHistory] GET $uri');

    final response = await _sendAuthorized(
      (authHeaders) => http
          .get(
            uri,
            headers: {
              ...authHeaders,
              ..._langHeader(),
            },
          )
          .timeout(_lightTimeout),
    );

    debugPrint(
      '[fetchHistory] status=${response.statusCode} bodyLength=${response.body.length}',
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      _throwForResponse(response, '加载历史失败');
    }

    final payload = _decodeBody(response);
    final items = payload['items'] as List<dynamic>? ?? [];
    return items
        .map(
          (item) => AnalysisHistoryItem.fromMap(
            Map<String, dynamic>.from(item as Map),
          ),
        )
        .toList();
  }

  Future<void> deleteHistoryItem(String id) async {
    if (!ApiConfig.isBackendConfigured) {
      throw Exception('BACKEND_API_URL 未配置');
    }

    final response = await _sendAuthorized(
      (authHeaders) => http
          .delete(
            _buildUri('/api/history/$id'),
            headers: {
              ...authHeaders,
              ..._langHeader(),
            },
          )
          .timeout(_lightTimeout),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      _throwForResponse(response, '删除失败');
    }
  }

  Future<void> deleteAccount() async {
    if (!ApiConfig.isBackendConfigured) {
      throw Exception('BACKEND_API_URL 未配置');
    }

    final response = await _sendAuthorized(
      (authHeaders) => http
          .delete(
            _buildUri('/api/user'),
            headers: {
              ...authHeaders,
              ..._langHeader(),
            },
          )
          .timeout(_lightTimeout),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      _throwForResponse(response, '注销账号失败');
    }
  }

  Future<UsageStatus> getUsage() async {
    if (!ApiConfig.isBackendConfigured) {
      throw Exception('BACKEND_API_URL 未配置');
    }

    final response = await _sendAuthorized(
      (authHeaders) => http
          .get(
            _buildUri('/api/usage'),
            headers: {
              ...authHeaders,
              ..._langHeader(),
            },
          )
          .timeout(_lightTimeout),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      _throwForResponse(response, '获取额度失败');
    }

    return UsageStatus.fromMap(_decodeBody(response));
  }
}

/// OCR 识别结果
class OcrResult {
  final String rawText;
  final List<String> ingredientLines;
  final int ingredientCount;

  OcrResult({
    required this.rawText,
    required this.ingredientLines,
    required this.ingredientCount,
  });

  factory OcrResult.fromMap(Map<String, dynamic> map) {
    return OcrResult(
      rawText: map['rawText']?.toString() ?? '',
      ingredientLines: (map['ingredientLines'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      ingredientCount: (map['ingredientCount'] as num?)?.toInt() ?? 0,
    );
  }

  /// 默认展示文本：优先用解析出的配料行，否则用原始 OCR 文本
  String get displayText =>
      ingredientLines.isNotEmpty ? ingredientLines.join('，') : rawText;
}

/// 未授权异常 - 用于 401 错误
class UnauthorizedException implements Exception {
  final String message;

  UnauthorizedException(this.message);

  @override
  String toString() => message;
}

/// 无权限异常 - 用于 403 错误
class ForbiddenException implements Exception {
  final String message;

  ForbiddenException(this.message);

  @override
  String toString() => message;
}
