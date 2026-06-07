import 'package:flutter/foundation.dart';
import '../models/subscription_status.dart';
import 'auth_service.dart';
import 'backend_api_service.dart';
import 'revenuecat_service.dart';

class SubscriptionManager with ChangeNotifier {
  static final SubscriptionManager _instance = SubscriptionManager._internal();

  factory SubscriptionManager() => _instance;

  SubscriptionManager._internal();

  final BackendApiService _backendApiService = BackendApiService();
  final AuthService _authService = AuthService();
  final RevenueCatService _revenueCatService = RevenueCatService();

  bool _isInitialized = false;
  bool _isLoading = false;
  String? _errorMessage;
  SubscriptionStatus? _status;

  Future<void> _initialize() async {
    try {
      _isLoading = true;
      notifyListeners();

      // 将当前 Supabase 用户关联到 RevenueCat，确保购买可追溯
      final userId = _authService.currentUser?.id;
      await _revenueCatService.syncCurrentUser(userId);

      await _loadStatus();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = '订阅服务初始化失败: $e';
    } finally {
      _isInitialized = true;
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> ensureInitialized() async {
    if (!_isInitialized) {
      await _initialize();
    }
  }

  void reset() {
    _isInitialized = false;
    _status = null;
    _errorMessage = null;
    _revenueCatService.syncCurrentUser(null);
  }

  Future<void> _loadStatus() async {
    if (!_authService.isSignedIn) {
      _status = null;
      return;
    }

    try {
      _status = await _backendApiService.getSubscriptionStatus();
    } catch (_) {
      _status ??= const SubscriptionStatus.free();
    }
  }

  bool get isInitialized => _isInitialized;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  bool get isProUser => _status?.isPro ?? false;
  String? get subscriptionStatus => _status?.subscriptionStatus;
  String? get subscriptionExpirationDate => _status?.expirationDate;
  SubscriptionStatus? get backendStatus => _status;

  Future<void> purchasePackage(dynamic package) async {
    try {
      await ensureInitialized();
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      await _revenueCatService.purchasePackage(package);

      await _backendApiService.syncSubscriptionStatus(
        isPro: true,
        source: 'revenuecat',
      );
      await _loadStatus();
    } catch (e) {
      _errorMessage = '购买失败: $e';
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> restorePurchases() async {
    try {
      await ensureInitialized();
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      final customerInfo = await _revenueCatService.restorePurchases();
      final hasActiveEntitlement = customerInfo.entitlements.active.isNotEmpty;

      await _backendApiService.syncSubscriptionStatus(
        isPro: hasActiveEntitlement,
        source: 'revenuecat',
      );
      await _loadStatus();
    } catch (e) {
      _errorMessage = '恢复购买失败: $e';
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> reloadSubscriptionStatus() async {
    try {
      await ensureInitialized();
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      await _loadStatus();
    } catch (e) {
      _errorMessage = '重新加载订阅状态失败: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// 乐观更新：购买成功后立即让 UI 显示 Pro 状态，不等网络请求
  void applyOptimisticPro() {
    _status = SubscriptionStatus(
      isPro: true,
      entitlementId: 'pro_access',
      source: 'optimistic',
      subscriptionStatus: 'active',
      expirationDate: null,
      syncedAt: DateTime.now().toIso8601String(),
    );
    _errorMessage = null;
    notifyListeners();
  }

  /// 用服务器返回的状态直接更新，无需额外的 GET 请求
  void applyStatus(SubscriptionStatus status) {
    _status = status;
    _errorMessage = null;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _revenueCatService.dispose();
    super.dispose();
  }
}
