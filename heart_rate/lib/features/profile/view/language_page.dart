import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_supported_languages.dart';
import '../../../core/localization/app_language_controller.dart';
import '../../../l10n/generated/app_localizations.dart';

/// 界面语言选择页。标题跟随当前语言，英文副标题固定。
class LanguagePage extends StatelessWidget {
  const LanguagePage({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final controller = context.watch<AppLanguageController>();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
          child: Column(
            children: [
              _TopBar(title: localizations.switchLanguage),
              const SizedBox(height: 12),
              Expanded(
                child: ListView(
                  children: [
                    for (final option in AppSupportedLanguages.options)
                      _LanguageRow(
                        title: _localizedLanguageName(
                          localizations,
                          option.code,
                        ),
                        subtitle: option.englishName,
                        isSelected: option.code == controller.languageCode,
                        onTap: () => controller.changeLanguage(option.code),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 根据当前界面语言生成语言名称；中文界面展示中文名，其余界面展示英文名。
  String _localizedLanguageName(AppLocalizations localizations, String code) {
    final isChinese = localizations.localeName == 'zh';
    if (!isChinese) {
      return AppSupportedLanguages.options
          .firstWhere((option) => option.code == code)
          .englishName;
    }
    return switch (code) {
      'zh' => '简体中文',
      'en' => '英语',
      'es' => '西班牙语',
      'fr' => '法语',
      'de' => '德语',
      'it' => '意大利语',
      'pt' => '葡萄牙语',
      'nl' => '荷兰语',
      'pl' => '波兰语',
      'sv' => '瑞典语',
      'da' => '丹麦语',
      'no' => '挪威语',
      'fi' => '芬兰语',
      _ => 'English',
    };
  }
}

class _LanguageRow extends StatelessWidget {
  const _LanguageRow({
    required this.title,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
  });

  /// 当前语言在界面中的显示名称。
  final String title;

  /// 固定英文副标题，用于帮助多语言用户识别语言。
  final String subtitle;

  /// 是否为当前已保存的界面语言。
  final bool isSelected;

  /// 点击后立即切换语言并写入本地存储。
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(bottom: BorderSide(color: AppColors.line)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              const CircleAvatar(
                radius: 12,
                backgroundColor: AppColors.primary,
                child: Icon(Icons.check_rounded, color: Colors.white, size: 16),
              ),
          ],
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.title});

  /// 顶部标题，会跟随当前界面语言变化。
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(
            Icons.chevron_left_rounded,
            size: 32,
            color: AppColors.primary,
          ),
        ),
        Expanded(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w900),
          ),
        ),
        const SizedBox(width: 48),
      ],
    );
  }
}
