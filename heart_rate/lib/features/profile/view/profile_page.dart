import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/app_icon_tile.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../paywall/model/paywall_entry_state.dart';
import '../model/subscription_state.dart';
import '../viewmodel/profile_view_model.dart';

/// 我的页。仅展示匿名账户相关设置、权益、支持和数据删除入口。
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final viewModel = context.watch<ProfileViewModel>();
    final entitlement = viewModel.entitlement;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 20, 18, 24),
        children: [
          _SettingsGroup(
            children: [
              _SettingsCell(
                icon: Icons.refresh_rounded,
                iconColor: AppColors.amber,
                iconBackground: AppColors.amberSoft,
                title: _proTitle(
                  localizations,
                  entitlement.subscriptionState,
                  entitlement.proExpiresAt,
                ),
                onTap: () => context.push(
                  '/paywall',
                  extra: _paywallState(entitlement.subscriptionState),
                ),
              ),
              _SettingsCell(
                icon: Icons.monitor_heart_rounded,
                title: entitlement.isPro
                    ? localizations.entitlementUnlimited
                    : localizations.entitlementFreeReports(
                        entitlement.remainingFreeReports,
                      ),
              ),
            ],
          ),
          _SettingsGroup(
            children: [
              _SettingsCell(
                icon: Icons.translate_rounded,
                title: localizations.switchLanguage,
                onTap: () => context.push('/language'),
              ),
            ],
          ),
          _SettingsGroup(
            children: [
              _SettingsCell(
                icon: Icons.shield_outlined,
                title: localizations.privacyPolicy,
                onTap: () => context.push('/legal/privacy'),
              ),
              _SettingsCell(
                icon: Icons.description_outlined,
                title: localizations.termsOfService,
                onTap: () => context.push('/legal/terms'),
              ),
              _SettingsCell(
                icon: Icons.chat_bubble_outline_rounded,
                title: localizations.contactSupport,
                onTap: () => context.push('/support'),
              ),
              _SettingsCell(
                icon: Icons.delete_outline_rounded,
                iconColor: AppColors.coral,
                iconBackground: AppColors.coralSoft,
                title: localizations.deleteAllData,
                titleColor: AppColors.coral,
                onTap: () => _showDeleteDialog(context, viewModel),
              ),
            ],
          ),
          _SettingsGroup(
            children: [
              _SettingsCell(
                icon: Icons.ios_share_rounded,
                title: localizations.shareApp,
                onTap: () {
                  SharePlus.instance.share(
                    ShareParams(
                      text: 'https://apps.apple.com/app/id0000000000',
                    ),
                  );
                },
              ),
              _SettingsCell(
                icon: Icons.info_outline_rounded,
                title: localizations.about,
                onTap: () => context.push('/about'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 根据订阅状态生成第一行专业版入口标题。
  String _proTitle(
    AppLocalizations localizations,
    SubscriptionState state,
    DateTime? expiresAt,
  ) {
    return switch (state) {
      SubscriptionState.neverPurchased => localizations.getPro,
      SubscriptionState.active => localizations.proExpiresAt(
        _formatDate(expiresAt!),
      ),
      SubscriptionState.expired => localizations.restorePro,
    };
  }

  /// 将个人页订阅状态映射为支付页入口状态。
  PaywallEntryState _paywallState(SubscriptionState state) {
    return switch (state) {
      SubscriptionState.neverPurchased => PaywallEntryState.notPro,
      SubscriptionState.active => PaywallEntryState.active,
      SubscriptionState.expired => PaywallEntryState.expired,
    };
  }

  /// 展示 Pro 到期日，当前使用固定年月日格式。
  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  /// 删除所有数据前的二次确认弹窗；确认后只重置服务端权益状态，不清理 Keychain 标记。
  Future<void> _showDeleteDialog(
    BuildContext context,
    ProfileViewModel viewModel,
  ) {
    final localizations = AppLocalizations.of(context)!;
    return showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          icon: const Icon(
            Icons.warning_amber_rounded,
            color: AppColors.coral,
            size: 42,
          ),
          title: Text(
            localizations.deleteAllDataQuestion,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w900),
          ),
          content: Text(localizations.deleteAllDataDescription),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(localizations.cancel),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: AppColors.coral),
              onPressed: () async {
                await viewModel.resetAfterDeletingData();
                if (!context.mounted) {
                  return;
                }
                Navigator.of(context).pop();
              },
              child: Text(localizations.confirmDelete),
            ),
          ],
        );
      },
    );
  }
}

class _SettingsGroup extends StatelessWidget {
  const _SettingsGroup({required this.children});

  /// 当前设置分组中的所有 cell。
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.line),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F122D2A),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }
}

class _SettingsCell extends StatelessWidget {
  const _SettingsCell({
    required this.icon,
    required this.title,
    this.onTap,
    this.iconColor = AppColors.primary,
    this.iconBackground = AppColors.primarySoft,
    this.titleColor = AppColors.ink,
  });

  /// 左侧图标，帮助用户快速识别设置项。
  final IconData icon;

  /// 设置项标题，页面中不展示副标题。
  final String title;

  /// 点击行为；为空时不显示右侧箭头。
  final VoidCallback? onTap;

  /// 图标前景色。
  final Color iconColor;

  /// 图标背景色。
  final Color iconBackground;

  /// 标题颜色，删除数据等风险操作会使用警示色。
  final Color titleColor;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 58),
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.line)),
        ),
        child: Row(
          children: [
            AppIconTile(
              icon: icon,
              foreground: iconColor,
              background: iconBackground,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: titleColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            if (onTap != null)
              const Icon(Icons.chevron_right_rounded, color: AppColors.subtle),
          ],
        ),
      ),
    );
  }
}
