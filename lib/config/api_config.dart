import 'package:flutter_dotenv/flutter_dotenv.dart';

// 客户端只保留后端地址；任何数据库或第三方密钥都不得打进 App 包。
class ApiConfig {
  static String _read(String key) {
    return dotenv.env[key]?.trim() ?? '';
  }

  static String get backendApiUrl => _read('BACKEND_API_URL');

  static bool get isBackendConfigured {
    return backendApiUrl.isNotEmpty;
  }
}
