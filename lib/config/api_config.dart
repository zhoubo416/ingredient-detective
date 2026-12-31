import 'package:flutter_dotenv/flutter_dotenv.dart';

// 客户端只保留后端地址；任何数据库或第三方密钥都不得打进 App 包。
class ApiConfig {
  static String _read(String key) {
    return dotenv.env[key]?.trim() ?? '';
  }

  static String get backendApiUrl {
    const override = String.fromEnvironment('BACKEND_API_URL');
    return override.isEmpty ? _read('BACKEND_API_URL') : override;
  }

  static bool get isBackendConfigured {
    return backendApiUrl.isNotEmpty;
  }
}
