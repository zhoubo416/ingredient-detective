import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../config/api_config.dart';
import '../l10n/app_localizations.dart';
import '../models/auth_feedback.dart';
import '../services/auth_service.dart';
import '../theme/app_style.dart';
import '../widgets/app_logo.dart';
import 'home_page.dart';
import 'privacy_policy_page.dart';
import 'terms_of_service_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final AuthService _authService = AuthService();

  bool _isSignUp = false;
  bool _isSubmitting = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  String? _message;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _navigateAfterLogin() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context, true);
    } else {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
        (_) => false,
      );
    }
  }

  Future<void> _handleForgotPassword() async {
    // 暂不提供邮件找回：服务端尚未接入 SMTP
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(AppLocalizations.of(ctx).login_forgotPasswordTitle),
        content: Text(AppLocalizations.of(ctx).login_forgotPasswordUnavailable),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(AppLocalizations.of(ctx).common_confirm),
          ),
        ],
      ),
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Extra check: confirm password must match on sign up
    if (_isSignUp &&
        _passwordController.text != _confirmPasswordController.text) {
      setState(
        () => _message = AppLocalizations.of(context).login_passwordsNotMatch,
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
      _message = null;
    });

    try {
      if (!_isSignUp) {
        await _authService.signIn(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );

        if (!mounted) return;
        _navigateAfterLogin();
      } else {
        await _authService.signUp(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );

        if (!mounted) return;
        _navigateAfterLogin();
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _message = AuthFeedback.fromError(e, AppLocalizations.of(context));
      });
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isConfigured = ApiConfig.isBackendConfigured;

    return Scaffold(
      backgroundColor: AppColors.pageBg,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final maxWidth = constraints.maxWidth > 420
                ? 420.0
                : constraints.maxWidth;
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
              child: Center(
                child: SizedBox(
                  width: maxWidth,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (Navigator.canPop(context))
                        const Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: BackButton(),
                        )
                      else
                        const SizedBox(height: 40),
                      Row(
                        children: [
                          const AppLogo(size: 44),
                          const SizedBox(width: 12),
                          Flexible(
                            child: Text(
                              AppLocalizations.of(context).home_title,
                              style: Theme.of(context).textTheme.headlineMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.panelStart,
                                  ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _isSignUp
                            ? AppLocalizations.of(context).login_subtitleSignUp
                            : AppLocalizations.of(context).login_subtitleSignIn,
                        style: TextStyle(
                          color: AppColors.inkSoft,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 32),
                      Row(
                        children: [
                          Expanded(child: Divider(color: AppColors.line)),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              AppLocalizations.of(context).login_emailLogin,
                              style: TextStyle(
                                color: AppColors.inkFaint,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          Expanded(child: Divider(color: AppColors.line)),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              decoration: InputDecoration(
                                labelText: AppLocalizations.of(
                                  context,
                                ).login_emailLabel,
                                hintText: AppLocalizations.of(
                                  context,
                                ).login_emailHint,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                filled: true,
                                fillColor: Colors.white,
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return AppLocalizations.of(
                                    context,
                                  ).login_emailRequired;
                                }
                                if (!value.contains('@')) {
                                  return AppLocalizations.of(
                                    context,
                                  ).login_emailInvalid;
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              decoration: InputDecoration(
                                labelText: AppLocalizations.of(
                                  context,
                                ).login_passwordLabel,
                                hintText: AppLocalizations.of(
                                  context,
                                ).login_passwordHint,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                filled: true,
                                fillColor: Colors.white,
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePassword
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                    size: 20,
                                  ),
                                  onPressed: () => setState(
                                    () => _obscurePassword = !_obscurePassword,
                                  ),
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return AppLocalizations.of(
                                    context,
                                  ).login_passwordRequired;
                                }
                                if (value.length < 6) {
                                  return AppLocalizations.of(
                                    context,
                                  ).login_passwordMinLength;
                                }
                                return null;
                              },
                            ),
                            if (_isSignUp) ...[
                              const SizedBox(height: 16),
                              TextFormField(
                                controller: _confirmPasswordController,
                                obscureText: _obscureConfirmPassword,
                                decoration: InputDecoration(
                                  labelText: AppLocalizations.of(
                                    context,
                                  ).login_confirmPasswordLabel,
                                  hintText: AppLocalizations.of(
                                    context,
                                  ).login_confirmPasswordHint,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  filled: true,
                                  fillColor: Colors.white,
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      _obscureConfirmPassword
                                          ? Icons.visibility_off
                                          : Icons.visibility,
                                      size: 20,
                                    ),
                                    onPressed: () => setState(
                                      () => _obscureConfirmPassword =
                                          !_obscureConfirmPassword,
                                    ),
                                  ),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return AppLocalizations.of(
                                      context,
                                    ).login_confirmPasswordRequired;
                                  }
                                  if (value != _passwordController.text) {
                                    return AppLocalizations.of(
                                      context,
                                    ).login_passwordsNotMatch;
                                  }
                                  return null;
                                },
                              ),
                            ],
                            if (!_isSignUp)
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton(
                                  onPressed: _isSubmitting
                                      ? null
                                      : _handleForgotPassword,
                                  child: Text(
                                    AppLocalizations.of(
                                      context,
                                    ).login_forgotPassword,
                                    style: TextStyle(
                                      color: AppColors.inkSoft,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ),
                            if (_message != null) ...[
                              const SizedBox(height: 16),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: AppColors.dangerSoft,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: AppColors.dangerLine,
                                  ),
                                ),
                                child: Text(
                                  _message!,
                                  style: TextStyle(
                                    color: AppColors.danger,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ],
                            const SizedBox(height: 24),
                            FilledButton(
                              onPressed: !isConfigured || _isSubmitting
                                  ? null
                                  : _submit,
                              style: FilledButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: _isSubmitting
                                  ? const SizedBox(
                                      height: 18,
                                      width: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : Text(
                                      _isSignUp
                                          ? AppLocalizations.of(
                                              context,
                                            ).login_signUpButton
                                          : AppLocalizations.of(
                                              context,
                                            ).login_signInButton,
                                      style: const TextStyle(fontSize: 16),
                                    ),
                            ),
                            const SizedBox(height: 16),
                            Center(
                              child: TextButton(
                                onPressed: _isSubmitting
                                    ? null
                                    : () {
                                        setState(() {
                                          _isSignUp = !_isSignUp;
                                          _message = null;
                                          _confirmPasswordController.clear();
                                          _obscurePassword = true;
                                          _obscureConfirmPassword = true;
                                        });
                                      },
                                child: Text(
                                  _isSignUp
                                      ? AppLocalizations.of(
                                          context,
                                        ).login_toggleSignIn
                                      : AppLocalizations.of(
                                          context,
                                        ).login_toggleSignUp,
                                  style: TextStyle(color: AppColors.primary),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              _isSignUp
                                  ? AppLocalizations.of(
                                      context,
                                    ).login_agreementSignUp
                                  : AppLocalizations.of(
                                      context,
                                    ).login_agreementSignIn,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: AppColors.inkFaint,
                                fontSize: 12,
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const TermsOfServicePage(),
                                      ),
                                    );
                                  },
                                  child: Text(
                                    AppLocalizations.of(
                                      context,
                                    ).login_termsOfService,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ),
                                Text(
                                  AppLocalizations.of(context).login_and,
                                  style: const TextStyle(
                                    color: AppColors.inkFaint,
                                    fontSize: 12,
                                  ),
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const PrivacyPolicyPage(),
                                      ),
                                    );
                                  },
                                  child: Text(
                                    AppLocalizations.of(
                                      context,
                                    ).login_privacyPolicy,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            GestureDetector(
                              onTap: () async {
                                final uri = Uri.parse(
                                  'https://beian.miit.gov.cn/',
                                );
                                if (await canLaunchUrl(uri)) {
                                  await launchUrl(
                                    uri,
                                    mode: LaunchMode.externalApplication,
                                  );
                                }
                              },
                              child: Text(
                                AppLocalizations.of(context).login_icp,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: AppColors.inkFaint,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
