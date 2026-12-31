import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/api_config.dart';
import '../models/card_game_models.dart';
import 'auth_service.dart';
import 'backend_api_service.dart'
    show ApiException, ForbiddenException, UnauthorizedException;

const Duration _cardRequestTimeout = Duration(seconds: 20);

Map<String, dynamic> _asMap(dynamic value) =>
    value is Map ? Map<String, dynamic>.from(value) : const {};

/// 卡牌对决接口。所有数值和结算都在服务端完成，这里只负责传输和解析。
class CardGameService {
  static final CardGameService _instance = CardGameService._internal();

  factory CardGameService() => _instance;

  CardGameService._internal();

  final AuthService _authService = AuthService();

  bool get isSignedIn => _authService.isSignedIn;

  /// 查询参数必须交给 Uri 处理：直接拼进 path 会把 `?` 编码成 `%3F`，
  /// 服务端收到的是错误路径。
  Uri _buildUri(String path, [Map<String, String>? query]) {
    final baseUri = Uri.parse(ApiConfig.backendApiUrl);
    final normalizedPath = path.startsWith('/') ? path : '/$path';
    return baseUri.replace(
      path: '${baseUri.path}$normalizedPath'.replaceAll('//', '/'),
      queryParameters: query,
    );
  }

  Future<Map<String, dynamic>> _request(
    String method,
    String path, {
    Map<String, dynamic>? body,
    Map<String, String>? query,
  }) async {
    if (!ApiConfig.isBackendConfigured) {
      throw Exception('BACKEND_API_URL 未配置');
    }

    final session = await _authService.getValidSession();
    if (session == null || session.accessToken.isEmpty) {
      throw UnauthorizedException('当前未登录，请重新登录后再试');
    }

    final uri = _buildUri(path, query);
    final encodedBody = body == null ? null : jsonEncode(body);

    Future<http.Response> send(String accessToken) {
      final headers = {
        'Authorization': 'Bearer $accessToken',
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };
      switch (method) {
        case 'POST':
          return http
              .post(uri, headers: headers, body: encodedBody)
              .timeout(_cardRequestTimeout);
        case 'DELETE':
          return http
              .delete(uri, headers: headers)
              .timeout(_cardRequestTimeout);
        default:
          return http.get(uri, headers: headers).timeout(_cardRequestTimeout);
      }
    }

    var response = await send(session.accessToken);

    // 服务端判定 token 失效时续期后重试一次，避免让用户重新登录。
    if (response.statusCode == 401) {
      final renewed = await _authService.getValidSession(forceRefresh: true);
      if (renewed != null) {
        response = await send(renewed.accessToken);
      }
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      _throwForResponse(response);
    }

    if (response.body.isEmpty) {
      return const {};
    }

    try {
      final decoded = jsonDecode(response.body);
      return decoded is Map ? Map<String, dynamic>.from(decoded) : const {};
    } catch (_) {
      throw ApiException(
        statusCode: response.statusCode,
        code: 'invalid_response',
        message: '服务器返回了无法解析的数据',
      );
    }
  }

  Never _throwForResponse(http.Response response) {
    Map<String, dynamic> payload = const {};
    try {
      final decoded = jsonDecode(response.body);
      if (decoded is Map) {
        payload = Map<String, dynamic>.from(decoded);
      }
    } catch (_) {
      // 非 JSON 错误体
    }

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
      code: code.isEmpty ? 'request_failed' : code,
      message: code.isEmpty ? '请求失败，请稍后再试' : code,
      data: data,
    );
  }

  Future<CardOverview> fetchOverview() async {
    return CardOverview.fromMap(await _request('GET', '/api/cards'));
  }

  Future<GameCard> mintCard(String analysisId) async {
    final payload = await _request(
      'POST',
      '/api/cards',
      body: {'analysisId': analysisId},
    );
    return GameCard.fromMap(_asMap(payload['card']));
  }

  /// 查询这条分析是否已经铸过卡；未铸卡时返回 null。
  Future<GameCard?> fetchCardForAnalysis(String analysisId) async {
    final payload = await _request(
      'GET',
      '/api/cards/status',
      query: {'analysisId': analysisId},
    );
    if (payload['minted'] != true) return null;
    final card = payload['card'];
    if (card is! Map) return null;
    return GameCard.fromMap(Map<String, dynamic>.from(card));
  }

  Future<List<MarketListingData>> fetchMarket() async {
    final payload = await _request('GET', '/api/market');
    return (payload['listings'] as List<dynamic>? ?? const [])
        .whereType<Map>()
        .map(
          (item) => MarketListingData.fromMap(Map<String, dynamic>.from(item)),
        )
        .toList();
  }

  Future<MarketListingData> listCard(String cardId) async {
    final payload = await _request(
      'POST',
      '/api/market',
      body: {'cardId': cardId},
    );
    return MarketListingData.fromMap(_asMap(payload['listing']));
  }

  Future<void> cancelListing(String listingId) async {
    await _request('DELETE', '/api/market/$listingId');
  }

  Future<DuelRecordData> challenge({
    required String listingId,
    required String cardId,
    required String dimension,
  }) async {
    final payload = await _request(
      'POST',
      '/api/market/$listingId/challenge',
      body: {'cardId': cardId, 'dimension': dimension},
    );
    return DuelRecordData.fromMap(_asMap(payload['duel']));
  }

  Future<List<DuelRecordData>> fetchDuels({int limit = 30}) async {
    final payload = await _request(
      'GET',
      '/api/duels',
      query: {'limit': '$limit'},
    );
    return (payload['items'] as List<dynamic>? ?? const [])
        .whereType<Map>()
        .map((item) => DuelRecordData.fromMap(Map<String, dynamic>.from(item)))
        .toList();
  }

  Future<void> markDuelsSeen() async {
    await _request('POST', '/api/duels/seen');
  }

  Future<PointsStatus> fetchPoints() async {
    return PointsStatus.fromMap(await _request('GET', '/api/points'));
  }

  Future<CardProfile> upgrade(String kind) async {
    final payload = await _request(
      'POST',
      '/api/points/upgrade',
      body: {'kind': kind},
    );
    return CardProfile.fromMap(_asMap(payload['profile']));
  }
}
