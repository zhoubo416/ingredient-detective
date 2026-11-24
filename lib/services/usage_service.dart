import 'package:flutter/foundation.dart';

import '../models/usage_status.dart';
import 'backend_api_service.dart';

/// 全局持有「今日剩余次数」，让各页面显示同一份数据。
///
/// 之前额度只在 CameraPage 的 initState 里拉一次，而 CameraPage 挂在
/// HomePage 的 IndexedStack 里不会被重建，所以分析完回到首页时数字不会变。
/// 现在额度集中在这里，任何一次分析或刷新都会同步到所有监听者。
class UsageService {
  UsageService._internal();

  static final UsageService _instance = UsageService._internal();

  factory UsageService() => _instance;

  final BackendApiService _api = BackendApiService();

  final ValueNotifier<UsageStatus?> status = ValueNotifier<UsageStatus?>(null);

  /// 从服务端拉取最新额度。失败时保留旧值，不影响主流程。
  Future<void> refresh() async {
    try {
      status.value = await _api.getUsage();
    } catch (error) {
      debugPrint('UsageService.refresh failed: $error');
      // 额度展示失败不影响分析
    }
  }

  /// 使用服务端返回的权威额度覆盖本地值。
  void apply(UsageStatus? quota) {
    if (quota != null) {
      status.value = quota;
    }
  }

  /// 服务端没给额度时（旧版本后端）本地保守减一。
  void consumeOne() {
    final current = status.value;
    if (current == null) return;
    status.value = UsageStatus(
      limit: current.limit,
      used: current.used + 1,
      remaining: current.remaining > 0 ? current.remaining - 1 : 0,
      resetAt: current.resetAt,
    );
  }

  void reset() {
    status.value = null;
  }
}
