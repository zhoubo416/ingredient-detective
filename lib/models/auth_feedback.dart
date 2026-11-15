import '../services/auth_service.dart';

class AuthFeedback {
  const AuthFeedback._();

  static String fromError(Object error) {
    if (error is AuthException) {
      switch (error.code) {
        case 'invalid_credentials':
          return '邮箱或密码不正确';
        case 'email_already_registered':
          return '该邮箱已注册，请直接登录';
        case 'rate_limited':
          return '请求过于频繁，请稍后再试';
        case 'network_timeout':
          return '网络超时，请检查网络后重试';
        case 'network_error':
          return '网络异常，请检查网络后重试';
        case 'database_unavailable':
          return '服务暂时不可用，请稍后重试';
        case 'token_expired':
        case 'invalid_session':
        case 'missing_refresh_token':
        case 'invalid_refresh_token':
          return '登录状态已失效，请重新登录';
      }

      if (error.statusCode >= 500) {
        return '服务暂时不可用，请稍后重试';
      }
      return error.message;
    }

    return error.toString().replaceFirst('Exception: ', '');
  }
}
