import 'package:flutter/material.dart';
import 'package:purchases_flutter/purchases_flutter.dart' as rc;
import '../services/revenuecat_service.dart';

class SubscriptionPage extends StatefulWidget {
  const SubscriptionPage({super.key});

  @override
  State<SubscriptionPage> createState() => _SubscriptionPageState();
}

class _SubscriptionPageState extends State<SubscriptionPage> {
  final RevenueCatService _rc = RevenueCatService();
  late Future<List<rc.Package>> _packagesFuture;
  bool _isPurchasing = false;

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
        Navigator.of(context).pop(true);
      }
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

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: packages.length,
              itemBuilder: (context, index) {
                final package = packages[index];
                return _PackageCard(
                  package: package,
                  isPurchasing: _isPurchasing,
                  onPurchase: () => _purchase(package),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class _PackageCard extends StatelessWidget {
  final rc.Package package;
  final bool isPurchasing;
  final VoidCallback onPurchase;

  const _PackageCard({
    required this.package,
    required this.isPurchasing,
    required this.onPurchase,
  });

  @override
  Widget build(BuildContext context) {
    final product = package.storeProduct;
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              product.title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            if (product.description.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                product.description,
                style: TextStyle(color: Colors.grey[600], fontSize: 14),
              ),
            ],
            const SizedBox(height: 16),
            Text(
              product.priceString,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.green[700],
              ),
            ),
            const SizedBox(height: 16),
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
