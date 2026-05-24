import 'dart:ui';

/// 语言选项定义。标题跟随当前界面语言，英文副标题固定展示。
class AppLanguageOption {
  const AppLanguageOption({required this.code, required this.englishName});

  /// 语言代码，对应 ARB 文件名和 Locale.languageCode。
  final String code;

  /// 固定英文语言名，用作语言列表副标题。
  final String englishName;
}

/// 应用支持的界面语言列表。
class AppSupportedLanguages {
  AppSupportedLanguages._();

  /// 系统语言不受支持时使用的默认语言。
  static const fallbackCode = 'en';

  /// 语言选择页展示的语言选项。
  static const options = <AppLanguageOption>[
    AppLanguageOption(code: 'zh', englishName: 'Chinese Simplified'),
    AppLanguageOption(code: 'en', englishName: 'English'),
    AppLanguageOption(code: 'es', englishName: 'Spanish'),
    AppLanguageOption(code: 'fr', englishName: 'French'),
    AppLanguageOption(code: 'de', englishName: 'German'),
    AppLanguageOption(code: 'it', englishName: 'Italian'),
    AppLanguageOption(code: 'pt', englishName: 'Portuguese'),
    AppLanguageOption(code: 'nl', englishName: 'Dutch'),
    AppLanguageOption(code: 'pl', englishName: 'Polish'),
    AppLanguageOption(code: 'sv', englishName: 'Swedish'),
    AppLanguageOption(code: 'da', englishName: 'Danish'),
    AppLanguageOption(code: 'no', englishName: 'Norwegian'),
    AppLanguageOption(code: 'fi', englishName: 'Finnish'),
  ];

  /// Flutter 本地化系统使用的支持语言列表。
  static const supportedLocales = <Locale>[
    Locale('zh'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('de'),
    Locale('it'),
    Locale('pt'),
    Locale('nl'),
    Locale('pl'),
    Locale('sv'),
    Locale('da'),
    Locale('no'),
    Locale('fi'),
  ];

  /// 将系统语言映射到应用支持语言，不支持时回退英文。
  static String resolveSystemLanguageCode(Locale locale) {
    final languageCode = locale.languageCode.toLowerCase();
    final isSupported = options.any((option) => option.code == languageCode);
    return isSupported ? languageCode : fallbackCode;
  }
}
