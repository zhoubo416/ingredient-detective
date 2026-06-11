import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart' as rc;
import '../l10n/app_localizations.dart';
import '../services/backend_api_service.dart';
import '../services/revenuecat_service.dart';
import '../services/subscription_manager.dart';
import 'privacy_policy_page.dart';
import 'terms_of_service_page.dart';

class SubscriptionPage extends StatefulWidget {
  const SubscriptionPage({super.key});

  @override
  State<SubscriptionPage> createState() => _SubscriptionPageState();
}

class _SubscriptionPageState extends State<SubscriptionPage> {
  final RevenueCatService _rc = RevenueCatService();
  late Future<List<rc.Package>> _packagesFuture;
  bool _isPurchasing = false;
  bool _isRestoring = false;

  @override
  void initState() {
    super.initState();
    _packagesFuture = _loadOfferings();
  }

  Future<List<rc.Package>> _loadOfferings() async {
    await _rc.ensureConfigured();
    try {
      final offerings = await rc.Purchases.getOfferings();
      final current = offerings.current;
      if (current != null && current.availablePackages.isNotEmpty) {
        for (final pkg in current.availablePackages) {
          final intro = pkg.storeProduct.introductoryPrice;
          debugPrint(
            '[SubscriptionPage] package=${pkg.identifier} '
            'hasIntroPrice=${intro != null} '
            'introPrice=${intro?.price} '
            'introPeriod=${intro?.period} '
            'introUnit=${intro?.periodUnit} '
            'introNumUnits=${intro?.periodNumberOfUnits} '
            'introCycles=${intro?.cycles}',
          );
        }
        return current.availablePackages;
      }
      debugPrint('[SubscriptionPage] offerings empty: current=$current');
    } catch (e, stack) {
      debugPrint('[SubscriptionPage] loadOfferings error: $e');
      debugPrintStack(stackTrace: stack);
    }
    return [];
  }

  Future<void> _purchase(rc.Package package) async {
    setState(() => _isPurchasing = true);
    try {
      final result = await rc.Purchases.purchase(
        rc.PurchaseParams.package(package),
      );

      final hasActiveEntitlement =
          result.customerInfo.entitlements.active.isNotEmpty;

      if (!mounted) return;

      if (hasActiveEntitlement) {
        Navigator.of(context).pop(true);

        // 后台同步到后端，失败不影响已完成的购买
        _syncSubscriptionToBackend(result);
      }
    } on PlatformException catch (e, stack) {
      debugPrint(
        '[SubscriptionPage] RevenueCat PlatformException: '
        'code=${rc.PurchasesErrorHelper.getErrorCode(e)}, '
        'message=${e.message}, '
        'details=${e.details}',
      );
      debugPrintStack(stackTrace: stack);
      if (!mounted) return;
      final errorCode = rc.PurchasesErrorHelper.getErrorCode(e);
      final l10n = AppLocalizations.of(context);
      final message = errorCode == rc.PurchasesErrorCode.purchaseCancelledError
          ? l10n.subscription_purchaseCancelled
          : l10n.subscription_purchaseFailed;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    } catch (e, stack) {
      debugPrint('[SubscriptionPage] purchase error: $e');
      debugPrintStack(stackTrace: stack);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${AppLocalizations.of(context).subscription_purchaseError}: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isPurchasing = false);
    }
  }

  Future<void> _syncSubscriptionToBackend(rc.PurchaseResult result) async {
    // 乐观更新：UI 立即显示 Pro 状态
    SubscriptionManager().applyOptimisticPro();

    try {
      final status = await BackendApiService().syncSubscriptionStatus(
        isPro: true,
        source: 'revenuecat',
        subscriptionStatus:
            result.customerInfo.entitlements.active.values.first.identifier,
        expirationDate:
            result.customerInfo.entitlements.active.values.first.expirationDate,
      );
      // 用服务器返回的真实数据覆盖乐观更新
      SubscriptionManager().applyStatus(status);
    } catch (e) {
      debugPrint('[SubscriptionPage] backend sync failed, reverting: $e');
      // 同步失败则回退到服务器端的真实状态
      SubscriptionManager().reloadSubscriptionStatus();
    }
  }

  Future<void> _restorePurchases() async {
    setState(() => _isRestoring = true);
    try {
      final customerInfo = await rc.Purchases.restorePurchases();
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      if (customerInfo.entitlements.active.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.subscription_restoreSuccess)),
        );
        Navigator.of(context).pop(true);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.subscription_restoreNotFound)),
        );
      }
    } on PlatformException catch (e, stack) {
      debugPrint(
        '[SubscriptionPage] restore PlatformException: '
        'code=${rc.PurchasesErrorHelper.getErrorCode(e)}, '
        'message=${e.message}',
      );
      debugPrintStack(stackTrace: stack);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).subscription_restoreFailed)),
      );
    } catch (e, stack) {
      debugPrint('[SubscriptionPage] restore error: $e');
      debugPrintStack(stackTrace: stack);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${AppLocalizations.of(context).subscription_restoreError}: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isRestoring = false);
    }
  }

  /// 根据 RevenueCat package identifier 返回中文套餐信息
  _PlanInfo _getPlanInfo(rc.Package package) {
    final id = package.identifier.toLowerCase();
    final trial = _parseTrial(package.storeProduct.introductoryPrice);

    final l10n = AppLocalizations.of(context);
    if (id.contains('year') || id.contains('annual')) {
      return _PlanInfo(
        title: l10n.subscription_planAnnual,
        subtitle: l10n.subscription_planAnnualDesc,
        duration: l10n.subscription_planDurationYear,
        badge: l10n.subscription_bestValue,
        trialInfo: trial,
      );
    }
    if (id.contains('three_month')) {
      return _PlanInfo(
        title: l10n.subscription_planQuarterly,
        subtitle: l10n.subscription_planQuarterlyDesc,
        duration: l10n.subscription_planDurationQuarter,
        trialInfo: trial,
      );
    }
    if (id.contains('month')) {
      return _PlanInfo(
        title: l10n.subscription_planMonthly,
        subtitle: l10n.subscription_planMonthlyDesc,
        duration: l10n.subscription_planDurationMonth,
        trialInfo: trial,
      );
    }
    // 兜底：直接用 RevenueCat 返回的标题
    return _PlanInfo(
      title: package.storeProduct.title,
      subtitle: package.storeProduct.description,
      duration: '',
      trialInfo: trial,
    );
  }

  String? _parseTrial(rc.IntroductoryPrice? introPrice) {
    if (introPrice == null) return null;
    // price == 0 说明是免费试用
    if (introPrice.price != 0.0) return null;
    final l10n = AppLocalizations.of(context);
    final unit = introPrice.periodNumberOfUnits;
    final unitText = switch (introPrice.periodUnit) {
      rc.PeriodUnit.day => '$unit${l10n.subscription_unitDay}',
      rc.PeriodUnit.week => '$unit${l10n.subscription_unitWeek}',
      rc.PeriodUnit.month => '$unit${l10n.subscription_unitMonth}',
      rc.PeriodUnit.year => '$unit${l10n.subscription_unitYear}',
      _ => '$unit${l10n.subscription_unitDay}',
    };
    return '${l10n.subscription_trialPrefix}$unitText';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context).subscription_title),
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: FutureBuilder<List<rc.Package>>(
          future: _packagesFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            final packages = snapshot.data;
            if (packages == null || packages.isEmpty) {
              return _buildEmptyState();
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: packages.length + 1, // +1 for footer
              itemBuilder: (context, index) {
                if (index < packages.length) {
                  final package = packages[index];
                  final planInfo = _getPlanInfo(package);
                  return _PackageCard(
                    planInfo: planInfo,
                    price: package.storeProduct.priceString,
                    isPurchasing: _isPurchasing,
                    onPurchase: () => _purchase(package),
                  );
                }
                return _buildFooter();
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            AppLocalizations.of(context).subscription_loadError,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Text(
            AppLocalizations.of(context).subscription_retryHint,
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),
          OutlinedButton(
            onPressed: () {
              setState(() {
                _packagesFuture = _loadOfferings();
              });
            },
            child: Text(AppLocalizations.of(context).common_retry),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        // 自动续费说明
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[200]!),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.info_outline, size: 16, color: Colors.grey),
                  const SizedBox(width: 6),
                  Text(
                    AppLocalizations.of(context).subscription_infoTitle,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                AppLocalizations.of(context).subscription_infoContent,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  height: 1.6,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // 法律链接
        _buildLegalLink(
          icon: Icons.description_outlined,
          label: AppLocalizations.of(context).subscription_termsOfService,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const TermsOfServicePage(),
              ),
            );
          },
        ),
        const SizedBox(height: 4),
        _buildLegalLink(
          icon: Icons.privacy_tip_outlined,
          label: AppLocalizations.of(context).subscription_privacyPolicy,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const PrivacyPolicyPage(),
              ),
            );
          },
        ),

        const SizedBox(height: 16),

        // 恢复购买
        Center(
          child: TextButton(
            onPressed: _isRestoring ? null : _restorePurchases,
            child: _isRestoring
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(
                    AppLocalizations.of(context).subscription_restorePurchases,
                    style: TextStyle(color: Colors.green[700]),
                  ),
          ),
        ),

        const SizedBox(height: 32),
      ],
    );
  }

  Widget _buildLegalLink({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        child: Row(
          children: [
            Icon(icon, size: 18, color: Colors.green[700]),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: Colors.green[700],
                decoration: TextDecoration.underline,
              ),
            ),
            const Spacer(),
            Icon(Icons.chevron_right, size: 18, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }
}

class _PlanInfo {
  final String title;
  final String subtitle;
  final String duration;
  final String? badge;
  final String? trialInfo;
  const _PlanInfo({
    required this.title,
    required this.subtitle,
    required this.duration,
    this.badge,
    this.trialInfo,
  });
}

class _PackageCard extends StatelessWidget {
  final _PlanInfo planInfo;
  final String price;
  final bool isPurchasing;
  final VoidCallback onPurchase;

  const _PackageCard({
    required this.planInfo,
    required this.price,
    required this.isPurchasing,
    required this.onPurchase,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 标题行（含 badge 和时长）
            Row(
              children: [
                Expanded(
                  child: Text(
                    planInfo.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (planInfo.duration.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green[50],
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      planInfo.duration,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.green[700],
                      ),
                    ),
                  ),
                if (planInfo.badge != null) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.orange[50],
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      planInfo.badge!,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.orange[700],
                      ),
                    ),
                  ),
                ],
              ],
            ),

            // 描述
            const SizedBox(height: 6),
            Text(
              planInfo.subtitle,
              style: TextStyle(color: Colors.grey[600], fontSize: 14),
            ),

            const SizedBox(height: 16),

            // 价格 + 免费试用标签（同一行）
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  price,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.green[700],
                  ),
                ),
                if (planInfo.trialInfo != null) ...[
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.orange[50],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      planInfo.trialInfo!,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.orange[700],
                      ),
                    ),
                  ),
                ],
              ],
            ),

            // 试用说明
            if (planInfo.trialInfo != null) ...[
              const SizedBox(height: 10),
              Text(
                AppLocalizations.of(context).subscription_trialRenewal(planInfo.trialInfo!, price),
                style: TextStyle(fontSize: 12, color: Colors.grey[500]),
              ),
            ],

            const SizedBox(height: 16),

            // 购买按钮
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.green[700],
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: isPurchasing ? null : onPurchase,
                child: isPurchasing
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(AppLocalizations.of(context).subscription_subscribeNow, style: const TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
