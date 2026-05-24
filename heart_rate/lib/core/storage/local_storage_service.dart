import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 本地存储服务，区分普通偏好设置和敏感匿名账户凭证。
class LocalStorageService {
  static const _languageCodeKey = 'selected_language_code';
  static const _anonymousUserIdKey = 'anonymous_user_id';

  /// 敏感数据存储，iOS 对应 Keychain，Android 对应加密存储。
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  /// 读取用户手动选择或首次启动写入的界面语言。
  Future<String?> readLanguageCode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_languageCodeKey);
  }

  /// 保存当前界面语言，后续启动优先使用该值。
  Future<void> saveLanguageCode(String code) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageCodeKey, code);
  }

  /// 读取当前设备持有的匿名账号 ID。
  Future<String?> readAnonymousUserId() {
    return _secureStorage.read(key: _anonymousUserIdKey);
  }

  /// 保存匿名账号 ID；删除 App 后是否保留取决于平台安全存储策略。
  Future<void> saveAnonymousUserId(String userId) {
    return _secureStorage.write(key: _anonymousUserIdKey, value: userId);
  }

  /// 删除匿名账号 ID，仅用于调试或明确的本地重置流程。
  Future<void> deleteAnonymousUserId() {
    return _secureStorage.delete(key: _anonymousUserIdKey);
  }
}
