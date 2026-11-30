import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider/path_provider.dart';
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

  /// 应用内直接下载 APK 的地址；为空时退回浏览器打开 [downloadUrl]。
  final String? apkUrl;
  final int? fileSize;

  const AppUpdateInfo({
    required this.version,
    required this.buildNumber,
    required this.downloadUrl,
    required this.releaseNotes,
    this.apkUrl,
    this.fileSize,
  });

  bool get canInstallInApp => (apkUrl ?? '').isNotEmpty;

  factory AppUpdateInfo.fromMap(Map<String, dynamic> map) {
    final build = map['buildNumber'];
    final size = map['fileSize'];
    return AppUpdateInfo(
      version: map['version']?.toString() ?? '',
      buildNumber: build is num ? build.toInt() : int.tryParse('$build'),
      downloadUrl: map['downloadUrl']?.toString() ?? '',
      releaseNotes: map['releaseNotes']?.toString() ?? '',
      apkUrl: map['apkUrl']?.toString(),
      fileSize: size is num ? size.toInt() : int.tryParse('$size'),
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
      final uri = Uri.parse('${ApiConfig.backendApiUrl}/api/app/latest')
          .replace(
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

  /// 下载 APK 到临时目录，返回文件句柄。
  ///
  /// 蒲公英的下载地址会 302 到签名 OSS 地址，`http` 默认跟随重定向。
  /// 若返回的是网页（没有直链权限），抛 [ApkNotAvailableException]，
  /// 由调用方退回浏览器打开。
  Future<File> downloadApk(
    AppUpdateInfo release, {
    void Function(double progress)? onProgress,
  }) async {
    final url = release.apkUrl;
    if (url == null || url.isEmpty) {
      throw const ApkNotAvailableException('没有可用的安装包地址');
    }

    final dir = await getTemporaryDirectory();
    final target = File('${dir.path}/update-${release.version}.apk');
    if (await target.exists()) {
      await target.delete();
    }

    final client = http.Client();
    try {
      final request = http.Request('GET', Uri.parse(url));
      final response = await client.send(request).timeout(_requestTimeout);

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw Exception('下载失败（HTTP ${response.statusCode}）');
      }

      final contentType = response.headers['content-type'] ?? '';
      if (contentType.contains('text/html')) {
        throw const ApkNotAvailableException('下载地址返回的是网页');
      }

      final total = response.contentLength ?? release.fileSize ?? 0;
      final sink = target.openWrite();
      var received = 0;

      try {
        await for (final chunk in response.stream) {
          sink.add(chunk);
          received += chunk.length;
          if (total > 0) {
            onProgress?.call((received / total).clamp(0, 1));
          }
        }
      } finally {
        await sink.flush();
        await sink.close();
      }

      if (received == 0) {
        throw const ApkNotAvailableException('安装包为空');
      }

      onProgress?.call(1);
      return target;
    } finally {
      client.close();
    }
  }
}

/// 服务端没有提供可下载的 APK 直链。
class ApkNotAvailableException implements Exception {
  final String message;

  const ApkNotAvailableException(this.message);

  @override
  String toString() => message;
}
