import '../l10n/app_localizations.dart';
import '../services/auth_service.dart';

class AuthFeedback {
  const AuthFeedback._();

  static String fromError(Object error, AppLocalizations l) {
    if (error is! AuthException) return l.common_failed;
    return switch (error.code) {
      'invalid_credentials' => l.auth_invalid,
      'email_already_registered' => l.auth_registered,
      'rate_limited' => l.analysis_rateLimited,
      'network_timeout' || 'network_error' => l.error_networkError,
      'token_expired' ||
      'invalid_session' ||
      'missing_refresh_token' ||
      'invalid_refresh_token' => l.error_sessionExpired,
      'database_unavailable' => l.auth_unavailable,
      _ => error.statusCode >= 500 ? l.auth_unavailable : l.common_failed,
    };
  }
}
