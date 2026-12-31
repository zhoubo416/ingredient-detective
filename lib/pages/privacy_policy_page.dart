import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:http/http.dart' as http;

import '../config/api_config.dart';
import '../l10n/strings.dart';
import '../theme/app_style.dart';

class PrivacyPolicyPage extends StatefulWidget {
  const PrivacyPolicyPage({super.key});

  @override
  State<PrivacyPolicyPage> createState() => _PrivacyPolicyPageState();
}

class _PrivacyPolicyPageState extends State<PrivacyPolicyPage> {
  String _htmlContent = '';
  bool _isLoading = true;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _loadPrivacyPolicy();
  }

  Future<void> _loadPrivacyPolicy() async {
    try {
      final response = await http.get(
        Uri.parse('${ApiConfig.backendApiUrl}/api/privacy-policy'),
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
        title: Text(context.strings.login_privacyPolicy),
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
                _loadPrivacyPolicy();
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
