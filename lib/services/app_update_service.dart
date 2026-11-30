import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../config/api_config.dart';

const Duration _requestTimeout = Duration(seconds: 10);
const String _skippedVersionKey = 'appUpdate.skippedVersion';

/// 服务端返回的最新安卓版本。
class AppUpdateInfo {
  final String version;
  final int? buildNumber;
  final String downloadUrl;
  final String releaseNotes;

  const AppUpdateInfo({
    required this.version,
    required this.buildNumber,
    required this.downloadUrl,
    required this.releaseNotes,
  });

  factory AppUpdateInfo.fromMap(Map<String, dynamic> map) {
    final build = map['buildNumber'];
    return AppUpdateInfo(
      version: map['version']?.toString() ?? '',
      buildNumber: build is num ? build.toInt() : int.tryParse('$build'),
      downloadUrl: map['downloadUrl']?.toString() ?? '',
      releaseNotes: map['releaseNotes']?.toString() ?? '',
    );
  }
}

/// 解析成可比较的整数列表，忽略 `-beta` 之类的后缀。
List<int> _parseVersion(String version) {
  final core = version.split(RegExp(r'[-+]')).first.trim();
  if (core.isEmpty) return const [];

  return core.split('.').map((part) {
    final digits = RegExp(r'^\d+').stringMatch(part);
    return digits == null ? 0 : int.parse(digits);
  }).toList();
}

/// `remote` 比 `local` 新时返回 true。
bool isNewerVersion(String remote, String local) {
  final a = _parseVersion(remote);
  final b = _parseVersion(local);
  if (a.isEmpty) return false;

  final length = a.length > b.length ? a.length : b.length;
  for (var i = 0; i < length; i++) {
    final left = i < a.length ? a[i] : 0;
    final right = i < b.length ? b[i] : 0;
    if (left != right) return left > right;
  }
  return false;
}

class AppUpdateService {
  static final AppUpdateService _instance = AppUpdateService._internal();

  factory AppUpdateService() => _instance;

  AppUpdateService._internal();

  AppUpdateInfo? _latest;
  String? _currentVersion;
  int? _currentBuildNumber;

  String get currentVersion => _currentVersion ?? '';
  int? get currentBuildNumber => _currentBuildNumber;

  /// 只有 Android 侧载包需要自己检查更新；iOS 由 App Store 负责。
  bool get supported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  Future<void> _loadLocalVersion() async {
    if (_currentVersion != null) return;
    final info = await PackageInfo.fromPlatform();
    _currentVersion = info.version;
    _currentBuildNumber = int.tryParse(info.buildNumber);
  }

  /// 只读取本地版本，不发网络请求。
  Future<String> localVersion() async {
    await _loadLocalVersion();
    return _currentVersion ?? '';
  }

  /// 返回可用的更新；已是最新或检查失败时返回 null。
  Future<AppUpdateInfo?> check({bool ignoreSkipped = false}) async {
    if (!supported || !ApiConfig.isBackendConfigured) return null;

    await _loadLocalVersion();

    try {
      final uri = Uri.parse(
        '${ApiConfig.backendApiUrl}/api/app/latest',
      ).replace(
        queryParameters: {
          'platform': 'android',
          'currentVersion': _currentVersion ?? '',
        },
      );
      final response = await http
          .get(uri, headers: {'Accept': 'application/json'})
          .timeout(_requestTimeout);

      if (response.statusCode < 200 || response.statusCode >= 300) return null;

      final payload = jsonDecode(response.body);
      final releaseRaw = payload is Map ? payload['release'] : null;
      if (releaseRaw is! Map) return null;

      final release = AppUpdateInfo.fromMap(
        Map<String, dynamic>.from(releaseRaw),
      );
      if (release.version.isEmpty || release.downloadUrl.isEmpty) return null;

      var newer = isNewerVersion(release.version, _currentVersion ?? '');
      // 版本号相同时，只有服务端给了可信构建号才比较。
      if (!newer &&
          release.buildNumber != null &&
          _currentBuildNumber != null &&
          release.buildNumber! > _currentBuildNumber!) {
        newer = true;
      }
      if (!newer) return null;

      _latest = release;
      if (!ignoreSkipped && await _isSkipped(release.version)) {
        return null;
      }
      return release;
    } catch (error) {
      debugPrint('[appUpdate] 检查更新失败: $error');
      return null;
    }
  }

  Future<bool> _isSkipped(String version) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_skippedVersionKey) == version;
  }

  Future<void> skip(String version) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_skippedVersionKey, version);
  }

  Future<void> clearSkip() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_skippedVersionKey);
  }

  AppUpdateInfo? get latest => _latest;
}
