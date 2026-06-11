import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../services/backend_api_service.dart';
import 'analysis_result_page.dart';
import 'subscription_page.dart';

class OcrReviewPage extends StatefulWidget {
  final OcrResult ocrResult;
  final String? productName;
  final Map<String, dynamic>? userHealthProfile;

  const OcrReviewPage({
    super.key,
    required this.ocrResult,
    this.productName,
    this.userHealthProfile,
  });

  @override
  State<OcrReviewPage> createState() => _OcrReviewPageState();
}

class _OcrReviewPageState extends State<OcrReviewPage> {
  late final TextEditingController _textController;
  late final TextEditingController _productNameController;
  final BackendApiService _backendApiService = BackendApiService();
  bool _isAnalyzing = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: widget.ocrResult.displayText);
    _productNameController =
        TextEditingController(text: widget.productName ?? '');
  }

  @override
  void dispose() {
    _textController.dispose();
    _productNameController.dispose();
    super.dispose();
  }

  Future<void> _startAnalysis() async {
    final l10n = AppLocalizations.of(context)!;
    final text = _textController.text.trim();
    if (text.isEmpty) {
      setState(() => _error = l10n.ocr_review_enterContent);
      return;
    }

    setState(() {
      _isAnalyzing = true;
      _error = null;
    });

    try {
      final result = await _backendApiService.analyzeIngredientsText(
        text,
        productName: _productNameController.text.trim(),
        userHealthProfile: widget.userHealthProfile,
      );

      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => AnalysisResultPage(analysisResult: result),
        ),
      );
    } on ForbiddenException catch (e) {
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(l10n.ocr_review_proOnly),
          content: Text(e.message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(l10n.ocr_review_later),
            ),
            FilledButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SubscriptionPage(),
                  ),
                );
              },
              child: Text(l10n.ocr_review_upgradePro),
            ),
          ],
        ),
      );
      setState(() => _isAnalyzing = false);
    } catch (e) {
      setState(() {
        _error = '${l10n.ocr_review_analysisFailed}$e';
        _isAnalyzing = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F8F4),
      appBar: AppBar(
        title: Text(l10n.ocr_review_title),
        backgroundColor: const Color(0xFF2F7D32),
        foregroundColor: Colors.white,
        actions: [
          if (_isAnalyzing)
            const Padding(
              padding: EdgeInsets.only(right: 16),
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFDBEAFE)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline,
                        size: 18, color: Color(0xFF2563EB)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.ocr_review_description(widget.ocrResult.ingredientCount),
                        style: const TextStyle(
                          fontSize: 13,
                          height: 1.5,
                          color: Color(0xFF1E40AF),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              TextField(
                controller: _productNameController,
                decoration: InputDecoration(
                  labelText: l10n.ocr_review_productName,
                  hintText: l10n.ocr_review_productNameHint,
                  border: const OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              const SizedBox(height: 12),

              TextField(
                controller: _textController,
                maxLines: 10,
                decoration: InputDecoration(
                  labelText: l10n.ocr_review_ingredients,
                  hintText: l10n.ocr_review_ingredientsHint,
                  border: const OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 8),

              Text(
                l10n.ocr_review_delimiterHint,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.4,
                  color: Colors.grey[500],
                ),
              ),
              const SizedBox(height: 20),

              if (_error != null) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF2F2),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFFECACA)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.error_outline,
                          size: 16, color: Color(0xFFDC2626)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _error!,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF991B1B),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
              ],

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed:
                          _isAnalyzing ? null : () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: const BorderSide(color: Color(0xFFD1D5DB)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(l10n.ocr_review_back,
                          style: const TextStyle(color: Color(0xFF374151))),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: FilledButton.icon(
                      onPressed: _isAnalyzing ? null : _startAnalysis,
                      icon: _isAnalyzing
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(Icons.auto_awesome),
                      label: Text(_isAnalyzing
                          ? l10n.ocr_review_analyzing
                          : l10n.ocr_review_startAnalysis),
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF2F7D32),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
