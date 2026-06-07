import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart' as rc;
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
        return current.availablePackages;
      }
    } catch (_) {}
    return [];
  }

  Future<void> _purchase(rc.Package package) async {
    setState(() => _isPurchasing = true);
    try {
      final result = await rc.Purchases.purchase(
        rc.PurchaseParams.package(package),
      );
      if (result.customerInfo.entitlements.active.isNotEmpty && mounted) {
        await BackendApiService().syncSubscriptionStatus(
          isPro: true,
          source: 'revenuecat',
          subscriptionStatus: result.customerInfo.entitlements.active.values.first.identifier,
          expirationDate: result.customerInfo.entitlements.active.values.first.expirationDate,
        );
        await SubscriptionManager().reloadSubscriptionStatus();
        if (mounted) Navigator.of(context).pop(true);
      }
    } on PlatformException catch (e) {
      if (!mounted) return;
      final errorCode = rc.PurchasesErrorHelper.getErrorCode(e);
      final message = errorCode == rc.PurchasesErrorCode.purchaseCancelledError
          ? '购买已取消'
          : '购买失败';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('购买失败: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isPurchasing = false);
    }
  }

  Future<void> _restorePurchases() async {
    setState(() => _isRestoring = true);
    try {
      final customerInfo = await rc.Purchases.restorePurchases();
      if (!mounted) return;
      if (customerInfo.entitlements.active.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('购买已恢复')),
        );
        Navigator.of(context).pop(true);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('没有找到可恢复的购买记录')),
        );
      }
    } on PlatformException catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('恢复购买失败')),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('恢复购买失败: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isRestoring = false);
    }
  }

  /// 根据 RevenueCat package identifier 返回中文套餐信息
  _PlanInfo _getPlanInfo(rc.Package package) {
    final id = package.identifier.toLowerCase();
    if (id.contains('year') || id.contains('annual')) {
      return _PlanInfo(
        title: '年度会员',
        subtitle: '全年无限次拍照分析、相册上传和手动输入配料，含个性化健康提醒',
        duration: '1年',
        badge: '最划算',
      );
    }
    if (id.contains('three_month')) {
      return _PlanInfo(
        title: '季度会员',
        subtitle: '三个月无限次拍照分析、相册上传和手动输入配料',
        duration: '3个月',
      );
    }
    if (id.contains('month')) {
      return _PlanInfo(
        title: '月度会员',
        subtitle: '无限次拍照分析、相册上传和手动输入配料',
        duration: '1个月',
      );
    }
    // 兜底：直接用 RevenueCat 返回的标题
    return _PlanInfo(
      title: package.storeProduct.title,
      subtitle: package.storeProduct.description,
      duration: '',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('升级到 配料侦探 Pro'),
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
          const Text(
            '无法加载订阅选项',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          const Text(
            '请稍后重试',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),
          OutlinedButton(
            onPressed: () {
              setState(() {
                _packagesFuture = _loadOfferings();
              });
            },
            child: const Text('重试'),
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
              const Row(
                children: [
                  Icon(Icons.info_outline, size: 16, color: Colors.grey),
                  SizedBox(width: 6),
                  Text(
                    '订阅须知',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                '订阅后可解锁：拍照分析、相册上传分析、手动输入配料分析。\n'
                '确认购买后，将从你的 iTunes 账户扣款。'
                '订阅会在当前周期结束前 24 小时内自动续费，'
                '你可以在 iTunes 账户设置中管理或取消自动续费。',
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
          label: '用户协议',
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
          label: '隐私政策',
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
                    '恢复购买',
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
  const _PlanInfo({
    required this.title,
    required this.subtitle,
    required this.duration,
    this.badge,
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

            // 价格
            Text(
              price,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.green[700],
              ),
            ),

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
                    : const Text('立即订阅', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
