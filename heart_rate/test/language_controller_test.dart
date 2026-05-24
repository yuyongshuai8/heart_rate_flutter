import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heart_rate/core/constants/app_supported_languages.dart';

void main() {
  test('unsupported system language falls back to English', () {
    final languageCode = AppSupportedLanguages.resolveSystemLanguageCode(
      const Locale('ja'),
    );

    expect(languageCode, 'en');
  });

  test('supported system language is preserved', () {
    final languageCode = AppSupportedLanguages.resolveSystemLanguageCode(
      const Locale('zh'),
    );

    expect(languageCode, 'zh');
  });
}
