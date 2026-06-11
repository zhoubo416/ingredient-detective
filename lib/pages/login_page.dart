import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../config/api_config.dart';
import '../l10n/app_localizations.dart';
import '../models/auth_feedback.dart';
import '../services/auth_service.dart';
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

  Future<void> _handleGoogleSignIn() async {
    setState(() {
      _isSubmitting = true;
      _message = null;
    });

    try {
      final success = await _authService.signInWithGoogle();
      if (!mounted) return;

      if (success && _authService.isSignedIn) {
        _navigateAfterLogin();
      } else {
        setState(() {
          _message = AppLocalizations.of(context).login_googleFailed;
        });
      }
    } catch (e) {
      setState(() {
        _message = AuthFeedback.fromError(e);
      });
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  Future<void> _handleAppleSignIn() async {
    setState(() {
      _isSubmitting = true;
      _message = null;
    });

    try {
      final success = await _authService.signInWithApple();
      if (!mounted) return;

      if (success && _authService.isSignedIn) {
        _navigateAfterLogin();
      } else {
        setState(() {
          _message = AppLocalizations.of(context).login_appleFailed;
        });
      }
    } catch (e) {
      setState(() {
        _message = AuthFeedback.fromError(e);
      });
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  Future<void> _handleForgotPassword() async {
    final emailController = TextEditingController();
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(AppLocalizations.of(context).login_forgotPasswordTitle),
        content: TextField(
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            labelText: AppLocalizations.of(context).login_forgotPasswordLabel,
            hintText: AppLocalizations.of(context).login_forgotPasswordHint,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(AppLocalizations.of(context).common_cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(AppLocalizations.of(context).login_forgotPasswordSend),
          ),
        ],
      ),
    );

    if (result != true) return;
    final email = emailController.text.trim();
    if (email.isEmpty || !email.contains('@')) {
      setState(() => _message = AppLocalizations.of(context).login_forgotPasswordInvalidEmail);
      return;
    }

    setState(() {
      _isSubmitting = true;
      _message = null;
    });

    try {
      await _authService.resetPasswordForEmail(email: email);
      if (!mounted) return;
      setState(() => _message = AuthFeedback.resetPasswordSuccess());
    } catch (e) {
      setState(() => _message = AuthFeedback.fromError(e));
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Extra check: confirm password must match on sign up
    if (_isSignUp && _passwordController.text != _confirmPasswordController.text) {
      setState(() => _message = AppLocalizations.of(context).login_passwordsNotMatch);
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
        final response = await _authService.signUp(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );

        setState(() {
          _message = AuthFeedback.signUpSuccess(
            hasSession: response.session != null,
          );
        });

        if (response.session != null && mounted) {
          _navigateAfterLogin();
        }
      }
    } catch (e) {
      setState(() {
        _message = AuthFeedback.fromError(e);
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
    final isConfigured = ApiConfig.isSupabaseConfigured && ApiConfig.isBackendConfigured;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F7F2),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final maxWidth = constraints.maxWidth > 420 ? 420.0 : constraints.maxWidth;
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
              child: Center(
                child: SizedBox(
                  width: maxWidth,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 40),
                      Row(
                        children: [
                          Icon(Icons.restaurant_menu, size: 32, color: Colors.green[800]),
                          const SizedBox(width: 12),
                          Text(
                            AppLocalizations.of(context).home_title,
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green[800],
                                ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _isSignUp ? AppLocalizations.of(context).login_subtitleSignUp : AppLocalizations.of(context).login_subtitleSignIn,
                        style: TextStyle(color: Colors.grey[700], fontSize: 16),
                      ),
                      const SizedBox(height: 32),
                      Row(
                        children: [
                          Expanded(child: Divider(color: Colors.grey[300])),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text(AppLocalizations.of(context).login_emailLogin, style: TextStyle(color: Colors.grey[500], fontSize: 12)),
                          ),
                          Expanded(child: Divider(color: Colors.grey[300])),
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
                                labelText: AppLocalizations.of(context).login_emailLabel,
                                hintText: AppLocalizations.of(context).login_emailHint,
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                filled: true,
                                fillColor: Colors.white,
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return AppLocalizations.of(context).login_emailRequired;
                                }
                                if (!value.contains('@')) {
                                  return AppLocalizations.of(context).login_emailInvalid;
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              decoration: InputDecoration(
                                labelText: AppLocalizations.of(context).login_passwordLabel,
                                hintText: AppLocalizations.of(context).login_passwordHint,
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                filled: true,
                                fillColor: Colors.white,
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePassword ? Icons.visibility_off : Icons.visibility,
                                    size: 20,
                                  ),
                                  onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return AppLocalizations.of(context).login_passwordRequired;
                                }
                                if (value.length < 6) {
                                  return AppLocalizations.of(context).login_passwordMinLength;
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
                                  labelText: AppLocalizations.of(context).login_confirmPasswordLabel,
                                  hintText: AppLocalizations.of(context).login_confirmPasswordHint,
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                  filled: true,
                                  fillColor: Colors.white,
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      _obscureConfirmPassword ? Icons.visibility_off : Icons.visibility,
                                      size: 20,
                                    ),
                                    onPressed: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
                                  ),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return AppLocalizations.of(context).login_confirmPasswordRequired;
                                  }
                                  if (value != _passwordController.text) {
                                    return AppLocalizations.of(context).login_passwordsNotMatch;
                                  }
                                  return null;
                                },
                              ),
                            ],
                            if (!_isSignUp)
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton(
                                  onPressed: _isSubmitting ? null : _handleForgotPassword,
                                  child: Text(
                                    AppLocalizations.of(context).login_forgotPassword,
                                    style: TextStyle(color: Colors.grey[600], fontSize: 13),
                                  ),
                                ),
                              ),
                            if (_message != null) ...[
                              const SizedBox(height: 16),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: _message!.contains('成功') ? Colors.green[50] : Colors.red[50],
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: _message!.contains('成功') ? Colors.green[200]! : Colors.red[200]!,
                                  ),
                                ),
                                child: Text(
                                  _message!,
                                  style: TextStyle(
                                    color: _message!.contains('成功') ? Colors.green[700] : Colors.red[700],
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ],
                            const SizedBox(height: 24),
                            FilledButton(
                              onPressed: !isConfigured || _isSubmitting ? null : _submit,
                              style: FilledButton.styleFrom(
                                backgroundColor: _isSignUp ? Colors.green[600] : Colors.green[700],
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: _isSubmitting
                                  ? const SizedBox(
                                      height: 18,
                                      width: 18,
                                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                                    )
                                  : Text(
                                      _isSignUp ? AppLocalizations.of(context).login_signUpButton : AppLocalizations.of(context).login_signInButton,
                                      style: const TextStyle(fontSize: 16),
                                    ),
                            ),
                            const SizedBox(height: 16),
                            Center(
                              child: TextButton(
                                onPressed: _isSubmitting ? null : () {
                                  setState(() {
                                    _isSignUp = !_isSignUp;
                                    _message = null;
                                    _confirmPasswordController.clear();
                                    _obscurePassword = true;
                                    _obscureConfirmPassword = true;
                                  });
                                },
                                child: Text(
                                  _isSignUp ? AppLocalizations.of(context).login_toggleSignIn : AppLocalizations.of(context).login_toggleSignUp,
                                  style: TextStyle(color: Colors.green[700]),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              _isSignUp ? AppLocalizations.of(context).login_agreementSignUp : AppLocalizations.of(context).login_agreementSignIn,
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.grey[500], fontSize: 12),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => const TermsOfServicePage()),
                                    );
                                  },
                                  child: Text(AppLocalizations.of(context).login_termsOfService, style: const TextStyle(fontSize: 12)),
                                ),
                                Text(AppLocalizations.of(context).login_and, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                                TextButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => const PrivacyPolicyPage()),
                                    );
                                  },
                                  child: Text(AppLocalizations.of(context).login_privacyPolicy, style: const TextStyle(fontSize: 12)),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            GestureDetector(
                              onTap: () async {
                                final uri = Uri.parse('https://beian.miit.gov.cn/');
                                if (await canLaunchUrl(uri)) {
                                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                                }
                              },
                              child: Text(
                                AppLocalizations.of(context).login_icp,
                                textAlign: TextAlign.center,
                                style: TextStyle(color: Colors.grey[400], fontSize: 11),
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

class _SocialButton extends StatelessWidget {
  final Widget icon;
  final String label;
  final VoidCallback? onPressed;

  const _SocialButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14),
        side: BorderSide(color: Colors.grey[300]!),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon,
          const SizedBox(width: 12),
          Text(label),
        ],
      ),
    );
  }
}

class _GoogleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();

    final bluePaint = Paint()..color = const Color(0xFF4285F4);
    final greenPaint = Paint()..color = const Color(0xFF34A853);
    final yellowPaint = Paint()..color = const Color(0xFFFBBC05);
    final redPaint = Paint()..color = const Color(0xFFEA4335);

    final centerX = size.width / 2;
    final centerY = size.height / 2;
    final radius = size.width / 2;

    canvas.save();
    canvas.translate(centerX, centerY);

    path.reset();
    path.moveTo(0, -radius);
    path.arcToPoint(Offset(radius, 0), radius: Radius.circular(radius));
    path.lineTo(0, 0);
    path.close();
    canvas.drawPath(path, bluePaint);

    path.reset();
    path.moveTo(radius, 0);
    path.arcToPoint(Offset(0, radius), radius: Radius.circular(radius));
    path.lineTo(0, 0);
    path.close();
    canvas.drawPath(path, greenPaint);

    path.reset();
    path.moveTo(0, radius);
    path.arcToPoint(Offset(-radius, 0), radius: Radius.circular(radius));
    path.lineTo(0, 0);
    path.close();
    canvas.drawPath(path, yellowPaint);

    path.reset();
    path.moveTo(-radius, 0);
    path.arcToPoint(Offset(0, -radius), radius: Radius.circular(radius));
    path.lineTo(0, 0);
    path.close();
    canvas.drawPath(path, redPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
