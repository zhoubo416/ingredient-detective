import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../l10n/app_localizations.dart';
import '../services/analysis_stream_client.dart';
import '../services/backend_api_service.dart';
import '../services/guest_trial.dart';
import '../theme/app_style.dart';
import 'analysis_result_page.dart';

class OcrReviewPage extends StatefulWidget {
  final OcrResult ocrResult;
  final GuestTrial? trial;
  final String? productName;
  final Map<String, dynamic>? userHealthProfile;

  /// 原始图片：分析时一并上传，服务端据此把结果标记为图片来源（可铸卡）。
  final XFile? sourceImage;

  const OcrReviewPage({
    super.key,
    required this.ocrResult,
    this.trial,
    this.productName,
    this.userHealthProfile,
    this.sourceImage,
  });

  @override
  State<OcrReviewPage> createState() => _OcrReviewPageState();
}

class _OcrReviewPageState extends State<OcrReviewPage> {
  late final TextEditingController _textController;
  late final TextEditingController _productNameController;
  final AnalysisStreamClient _streamClient = AnalysisStreamClient();
  String? _error;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: widget.ocrResult.displayText);
    _productNameController = TextEditingController(
      text: widget.productName ?? '',
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    _productNameController.dispose();
    super.dispose();
  }

  void _startAnalysis() {
    final l10n = AppLocalizations.of(context);
    final text = _textController.text.trim();
    if (text.isEmpty) {
      setState(() => _error = l10n.ocr_review_enterContent);
      return;
    }

    final productName = _productNameController.text.trim();
    final healthProfile = widget.userHealthProfile;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => AnalysisResultPage(
          isGuest: widget.trial != null,
          allowMint: widget.trial == null,
          streamFactory: () => _streamClient.analyze(
            trial: widget.trial,
            image: widget.sourceImage,
            ingredientsText: text,
            productName: productName,
            healthProfile: healthProfile,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.pageBg,
      appBar: AppBar(
        title: Text(l10n.ocr_review_title),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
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
                  color: AppColors.infoSoft,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: AppColors.info.withValues(alpha: 0.18),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.info_outline,
                      size: 18,
                      color: AppColors.info,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.ocr_review_description(
                          widget.ocrResult.ingredientCount,
                        ),
                        style: const TextStyle(
                          fontSize: 13,
                          height: 1.5,
                          color: AppColors.info,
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
                  color: AppColors.inkFaint,
                ),
              ),
              const SizedBox(height: 20),

              if (_error != null) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.dangerSoft,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.dangerLine),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.error_outline,
                        size: 16,
                        color: AppColors.danger,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _error!,
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.danger,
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
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: const BorderSide(color: AppColors.line),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        l10n.ocr_review_back,
                        style: const TextStyle(color: AppColors.ink),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: FilledButton.icon(
                      onPressed: _startAnalysis,
                      icon: const Icon(Icons.auto_awesome),
                      label: Text(l10n.ocr_review_startAnalysis),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primary,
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
