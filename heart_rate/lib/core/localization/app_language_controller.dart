import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../constants/app_supported_languages.dart';
import '../storage/local_storage_service.dart';

/// 控制界面语言。首次启动时会把系统语言解析结果写入本地。
class AppLanguageController extends ChangeNotifier {
  AppLanguageController(this._storageService);

  /// 本地存储服务，用于读取和保存用户选择的界面语言。
  final LocalStorageService _storageService;

  /// 当前界面语言。
  Locale _locale = const Locale(AppSupportedLanguages.fallbackCode);

  /// 当前 Locale，传给 MaterialApp 驱动界面文案。
  Locale get locale => _locale;

  /// 当前语言代码，请求头会通过该值传给 Go API。
  String get languageCode => _locale.languageCode;

  /// 初始化语言：本地有值优先用本地，否则解析系统语言并写入本地。
  Future<void> loadInitialLocale() async {
    final storedCode = await _storageService.readLanguageCode();
    if (storedCode != null && storedCode.isNotEmpty) {
      _locale = Locale(storedCode);
      return;
    }

    final systemCode = AppSupportedLanguages.resolveSystemLanguageCode(
      PlatformDispatcher.instance.locale,
    );
    await _storageService.saveLanguageCode(systemCode);
    _locale = Locale(systemCode);
  }

  /// 用户手动切换语言后立即保存并刷新界面。
  Future<void> changeLanguage(String code) async {
    if (code == _locale.languageCode) {
      return;
    }

    await _storageService.saveLanguageCode(code);
    _locale = Locale(code);
    notifyListeners();
  }
}
