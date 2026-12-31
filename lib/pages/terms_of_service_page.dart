import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:http/http.dart' as http;

import '../config/api_config.dart';
import '../l10n/strings.dart';
import '../theme/app_style.dart';

class TermsOfServicePage extends StatefulWidget {
  const TermsOfServicePage({super.key});

  @override
  State<TermsOfServicePage> createState() => _TermsOfServicePageState();
}

class _TermsOfServicePageState extends State<TermsOfServicePage> {
  String _htmlContent = '';
  bool _isLoading = true;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _loadTermsOfService();
  }

  Future<void> _loadTermsOfService() async {
    try {
      final response = await http.get(
        Uri.parse('${ApiConfig.backendApiUrl}/api/terms'),
      );

      if (!mounted) return;
      if (response.statusCode == 200) {
        setState(() {
          _htmlContent = response.body;
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage = context.strings.common_loadFailed;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = context.strings.common_loadFailed;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.strings.login_termsOfService),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: _buildContent(),
    );
  }

  Widget _buildContent() {
    if (_isLoading) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text(context.strings.common_loading),
          ],
        ),
      );
    }

    if (_errorMessage.isNotEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error, size: 48, color: AppColors.danger),
            const SizedBox(height: 16),
            Text(
              _errorMessage,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.danger),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _isLoading = true;
                  _errorMessage = '';
                });
                _loadTermsOfService();
              },
              child: Text(context.strings.common_retry),
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Html(
        data: _htmlContent,
        style: {
          'body': Style(fontSize: FontSize(14), lineHeight: LineHeight(1.6)),
          'h1': Style(
            fontSize: FontSize(20),
            fontWeight: FontWeight.bold,
            color: AppColors.panelStart,
          ),
          'h2': Style(fontSize: FontSize(18), fontWeight: FontWeight.bold),
          'a': Style(
            color: AppColors.primary,
            textDecoration: TextDecoration.underline,
          ),
        },
      ),
    );
  }
}
