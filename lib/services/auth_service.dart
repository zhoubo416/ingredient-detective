import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../config/api_config.dart';

const _accessTokenKey = 'auth.accessToken';
const _refreshTokenKey = 'auth.refreshToken';
const _expiresAtKey = 'auth.expiresAt';
const _emailKey = 'auth.email';

const _requestTimeout = Duration(seconds: 20);
const _refreshSkew = Duration(minutes: 5);

class AuthSession {
  final String accessToken;
  final String refreshToken;
  final DateTime expiresAt;
  final String email;

  AuthSession({
    required this.accessToken,
    required this.refreshToken,
    required this.expiresAt,
    required this.email,
  });

  bool get isExpiringSoon =>
      DateTime.now().isAfter(expiresAt.subtract(_refreshSkew));
}

class AuthResult {
  final AuthSession session;
  final String userId;

  AuthResult(this.session, this.userId);
}

class AuthException implements Exception {
  final int statusCode;
  final String code;
  final String message;

  AuthException({required this.statusCode, required this.code, required this.message});

  bool get isConflict => statusCode == 409;

  @override
  String toString() => message;
}

class AuthService {
  static final AuthService _instance = AuthService._internal();

  factory AuthService() => _instance;

  AuthService._internal();

  final _stateController = StreamController<bool>.broadcast();
  AuthSession? _session;
  bool _restored = false;
  Future<AuthSession?>? _refreshInFlight;

  static bool get isConfigured => ApiConfig.isBackendConfigured;

  bool get isSignedIn => _session != null;

  String? get currentEmail => _session?.email;

  /// true/false 分别表示登录与登出。
  Stream<bool> get authStateChanges => _stateController.stream;

  Future<void> restore() async {
    if (_restored) return;
    _restored = true;

    final prefs = await SharedPreferences.getInstance();
    final accessToken = prefs.getString(_accessTokenKey);
    final refreshToken = prefs.getString(_refreshTokenKey);
    final expiresAtRaw = prefs.getString(_expiresAtKey);
    final email = prefs.getString(_emailKey);

    if (accessToken == null ||
        refreshToken == null ||
        expiresAtRaw == null ||
        email == null) {
      return;
    }

    final expiresAt = DateTime.tryParse(expiresAtRaw);
    if (expiresAt == null) {
      await _clearStored();
      return;
    }

    _session = AuthSession(
      accessToken: accessToken,
      refreshToken: refreshToken,
      expiresAt: expiresAt,
      email: email,
    );
    _stateController.add(true);
  }

  /// 返回可用的 access token；快过期时自动 refresh。
  Future<AuthSession?> getValidSession({bool forceRefresh = false}) async {
    await restore();

    final session = _session;
    if (session == null) return null;

    if (!forceRefresh && !session.isExpiringSoon) {
      return session;
    }

    return _refreshShared(session.refreshToken);
  }

  /// 并发请求同时需要刷新时共用一次 refresh。
  ///
  /// 服务端对 refresh token 做轮换，多个请求各刷一次会让后到的请求拿着已作废的
  /// token 失败，进而误触发 signOut。
  Future<AuthSession?> _refreshShared(String refreshToken) {
    final inFlight = _refreshInFlight;
    if (inFlight != null) {
      return inFlight;
    }

    late final Future<AuthSession?> future;
    future = _refresh(refreshToken).whenComplete(() {
      if (identical(_refreshInFlight, future)) {
        _refreshInFlight = null;
      }
    });
    _refreshInFlight = future;
    return future;
  }

  Future<AuthSession?> _refresh(String refreshToken) async {
    try {
      final response = await http
          .post(
            _uri('/api/auth/refresh'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'refreshToken': refreshToken}),
          )
          .timeout(_requestTimeout);

      if (response.statusCode != 200) {
        await signOut();
        return null;
      }

      final payload = jsonDecode(response.body) as Map<String, dynamic>;
      final next = await _storeFromPayload(payload);
      _stateController.add(true);
      return next;
    } catch (_) {
      // 网络异常不清除本地会话，下次再试
      return _session;
    }
  }

  Future<AuthResult> signIn({
    required String email,
    required String password,
  }) async {
    final payload = await _postJson('/api/auth/login', {
      'email': email.trim(),
      'password': password,
    });
    final session = await _storeFromPayload(payload);
    _stateController.add(true);
    return AuthResult(session, payload['user']?['id']?.toString() ?? '');
  }

  Future<AuthResult> signUp({
    required String email,
    required String password,
  }) async {
    final payload = await _postJson('/api/auth/signup', {
      'email': email.trim(),
      'password': password,
    });
    final session = await _storeFromPayload(payload);
    _stateController.add(true);
    return AuthResult(session, payload['user']?['id']?.toString() ?? '');
  }

  Future<void> signOut() async {
    final session = _session;
    _session = null;
    await _clearStored();
    _stateController.add(false);

    if (session != null) {
      try {
        await http
            .post(
              _uri('/api/auth/logout'),
              headers: {'Content-Type': 'application/json'},
              body: jsonEncode({'refreshToken': session.refreshToken}),
            )
            .timeout(_requestTimeout);
      } catch (_) {
        // 登出失败不影响本地状态
      }
    }
  }

  Future<void> deleteAccount() async {
    final session = await getValidSession();
    if (session == null) {
      throw AuthException(
        statusCode: 401,
        code: 'invalid_session',
        message: '当前未登录',
      );
    }

    final response = await http
        .delete(
          _uri('/api/user'),
          headers: {'Authorization': 'Bearer ${session.accessToken}'},
        )
        .timeout(_requestTimeout);

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw _toException(response);
    }

    _session = null;
    await _clearStored();
    _stateController.add(false);
  }

  Future<Map<String, dynamic>> _postJson(
    String path,
    Map<String, dynamic> body,
  ) async {
    http.Response response;
    try {
      response = await http
          .post(
            _uri(path),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(body),
          )
          .timeout(_requestTimeout);
    } on TimeoutException {
      throw AuthException(
        statusCode: 0,
        code: 'network_timeout',
        message: '网络超时，请稍后重试',
      );
    } catch (error) {
      throw AuthException(
        statusCode: 0,
        code: 'network_error',
        message: '网络错误：$error',
      );
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw _toException(response);
    }

    final decoded = jsonDecode(response.body);
    return decoded is Map ? Map<String, dynamic>.from(decoded) : {};
  }

  AuthException _toException(http.Response response) {
    String code = '';
    String message = '';
    try {
      final payload = jsonDecode(response.body);
      if (payload is Map) {
        code = payload['statusMessage']?.toString() ?? '';
        final data = payload['data'];
        if (data is Map && data['message'] is String) {
          message = data['message'] as String;
        }
        if (message.isEmpty) {
          message = payload['message']?.toString() ?? '';
        }
      }
    } catch (_) {
      message = response.body;
    }

    return AuthException(
      statusCode: response.statusCode,
      code: code,
      message: message.isNotEmpty ? message : (code.isNotEmpty ? code : '认证请求失败'),
    );
  }

  Future<AuthSession> _storeFromPayload(Map<String, dynamic> payload) async {
    final expiresIn = (payload['expiresIn'] as num?)?.toInt() ?? 7200;
    final user = payload['user'];
    final email = user is Map ? (user['email']?.toString() ?? '') : '';

    final session = AuthSession(
      accessToken: payload['accessToken']?.toString() ?? '',
      refreshToken: payload['refreshToken']?.toString() ?? '',
      expiresAt: DateTime.now().add(Duration(seconds: expiresIn)),
      email: email,
    );

    _session = session;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_accessTokenKey, session.accessToken);
    await prefs.setString(_refreshTokenKey, session.refreshToken);
    await prefs.setString(_expiresAtKey, session.expiresAt.toIso8601String());
    await prefs.setString(_emailKey, session.email);

    return session;
  }

  Future<void> _clearStored() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_accessTokenKey);
    await prefs.remove(_refreshTokenKey);
    await prefs.remove(_expiresAtKey);
    await prefs.remove(_emailKey);
  }

  Uri _uri(String path) {
    final baseUri = Uri.parse(ApiConfig.backendApiUrl);
    final normalizedPath = path.startsWith('/') ? path : '/$path';
    return baseUri.replace(
      path: '${baseUri.path}$normalizedPath'.replaceAll('//', '/'),
    );
  }

  @visibleForTesting
  Future<void> resetForTest() async {
    _session = null;
    _restored = false;
    await _clearStored();
  }
}
