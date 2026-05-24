import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../model/paywall_entry_state.dart';
import '../viewmodel/paywall_view_model.dart';

/// 专业版支付页。真实价格和购买流程后续由 StoreKit / Google Play 提供。
class PaywallPage extends StatelessWidget {
  const PaywallPage({super.key, required this.entryState});

  /// 支付页入口状态，用于区分未开通、已开通和已过期三种展示。
  final PaywallEntryState entryState;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.dark,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
          child: entryState == PaywallEntryState.active
              ? _ActivePaywall(localizations: localizations)
              : _PurchasePaywall(
                  entryState: entryState,
                  localizations: localizations,
                ),
        ),
      ),
    );
  }
}

class _PurchasePaywall extends StatelessWidget {
  const _PurchasePaywall({
    required this.entryState,
    required this.localizations,
  });

  /// 进入支付页时的权益状态，决定标题和主按钮文案。
  final PaywallEntryState entryState;

  /// 支付页文案入口，价格以外的文本都从多语言读取。
  final AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PaywallViewModel>();
    final isExpired = entryState == PaywallEntryState.expired;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _CloseButton(),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: Text(
                isExpired ? localizations.restorePro : localizations.unlockPro,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                  height: 1.05,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: AppColors.amber,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                localizations.pro,
                style: const TextStyle(fontWeight: FontWeight.w900),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          isExpired
              ? localizations.restoreProDescription
              : localizations.unlockProDescription,
          style: const TextStyle(color: Colors.white70, height: 1.5),
        ),
        const SizedBox(height: 18),
        _CompareTable(localizations: localizations),
        const Spacer(),
        _PlanTile(
          title: localizations.monthlyPlan,
          subtitle: localizations.monthlyPlanDescription,
          price: r'$4.99',
          cadence: localizations.month,
          isSelected: viewModel.selectedPlan == 'monthly',
          onTap: () => viewModel.selectPlan('monthly'),
        ),
        const SizedBox(height: 10),
        _PlanTile(
          title: localizations.yearlyPlan,
          subtitle: localizations.yearlyPlanDescription,
          price: r'$29.99',
          cadence: localizations.year,
          badge: localizations.betterValue,
          isSelected: viewModel.selectedPlan == 'yearly',
          onTap: () => viewModel.selectPlan('yearly'),
        ),
        const SizedBox(height: 14),
        GradientButton(
          label: isExpired
              ? localizations.restorePurchase
              : localizations.continueText,
          onPressed: () {},
        ),
        const SizedBox(height: 10),
        Center(
          child: Text(
            localizations.autoRenewHint,
            style: const TextStyle(color: Colors.white54, fontSize: 12),
          ),
        ),
        const SizedBox(height: 12),
        _FooterLinks(localizations: localizations),
      ],
    );
  }
}

class _ActivePaywall extends StatelessWidget {
  const _ActivePaywall({required this.localizations});

  /// 当前界面的多语言文案入口。
  final AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(alignment: Alignment.centerLeft, child: _CloseButton()),
        const Spacer(),
        Container(
          width: 96,
          height: 96,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              colors: [AppColors.primary, AppColors.cyan],
            ),
          ),
          child: const Icon(Icons.check_rounded, color: Colors.white, size: 48),
        ),
        const SizedBox(height: 22),
        Text(
          localizations.proActivated,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          localizations.proExpiresAt('2026-06-24'),
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 26),
        _ManageRow(
          label: localizations.currentPlan,
          value: localizations.yearlyPlan,
        ),
        _ManageRow(label: localizations.expiresAt, value: '2026-06-24'),
        _ManageRow(
          label: localizations.entitlementStatus,
          value: localizations.pro,
        ),
        const Spacer(),
        GradientButton(
          label: localizations.continueUsing,
          onPressed: () => context.pop(),
        ),
        const SizedBox(height: 10),
        Text(
          localizations.autoRenewHint,
          style: const TextStyle(color: Colors.white54, fontSize: 12),
        ),
        const SizedBox(height: 12),
        _FooterLinks(localizations: localizations),
      ],
    );
  }
}

class _CompareTable extends StatelessWidget {
  const _CompareTable({required this.localizations});

  /// 权益对比表的多语言文案入口。
  final AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _CompareRow(
          name: '',
          pro: localizations.pro,
          free: localizations.free,
          isHeader: true,
        ),
        _CompareRow(name: localizations.dailyMeasurement, pro: '✓', free: '3'),
        _CompareRow(name: localizations.deepMeasurement, pro: '✓', free: '×'),
        _CompareRow(
          name: localizations.fullReport,
          pro: '✓',
          free: localizations.basic,
        ),
        _CompareRow(
          name: localizations.deepMetricEvaluation,
          pro: '✓',
          free: '×',
        ),
        _CompareRow(
          name: localizations.reportHistorySaved,
          pro: '✓',
          free: localizations.basic,
        ),
        _CompareRow(name: localizations.restorePurchase, pro: '✓', free: '×'),
      ],
    );
  }
}

class _CompareRow extends StatelessWidget {
  const _CompareRow({
    required this.name,
    required this.pro,
    required this.free,
    this.isHeader = false,
  });

  /// 权益项名称，例如深度测量、完整报告。
  final String name;

  /// Pro 用户在该权益项上的可用状态。
  final String pro;

  /// 免费用户在该权益项上的可用状态。
  final String free;

  /// 是否为表头行，表头行使用更强的视觉权重。
  final bool isHeader;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Colors.white24)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              name,
              style: TextStyle(
                color: Colors.white.withValues(alpha: isHeader ? 0.88 : 0.9),
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          SizedBox(
            width: 56,
            child: _ValueText(value: pro, isHeader: isHeader),
          ),
          SizedBox(
            width: 56,
            child: _ValueText(value: free, isHeader: isHeader),
          ),
        ],
      ),
    );
  }
}

class _ValueText extends StatelessWidget {
  const _ValueText({required this.value, required this.isHeader});

  /// 表格单元格展示值，支持勾、叉、次数或普通文本。
  final String value;

  /// 是否属于表头，用于控制文本尺寸和颜色。
  final bool isHeader;

  @override
  Widget build(BuildContext context) {
    final color = value == '×'
        ? AppColors.coral
        : value == '✓'
        ? const Color(0xFF5CA8FF)
        : Colors.white;
    return Text(
      value,
      textAlign: TextAlign.center,
      style: TextStyle(
        color: color,
        fontSize: value == '✓' || value == '×' ? 24 : 14,
        fontWeight: FontWeight.w900,
      ),
    );
  }
}

class _PlanTile extends StatelessWidget {
  const _PlanTile({
    required this.title,
    required this.subtitle,
    required this.price,
    required this.cadence,
    required this.isSelected,
    required this.onTap,
    this.badge,
  });

  /// 订阅计划名称，例如月卡或年卡。
  final String title;

  /// 订阅计划说明，解释适合的使用场景。
  final String subtitle;

  /// 当前计划价格；后续会由 StoreKit / Google Play 商品信息替换。
  final String price;

  /// 价格周期，例如每月或每年。
  final String cadence;

  /// 当前计划是否被选中。
  final bool isSelected;

  /// 点击后切换当前选中的订阅计划。
  final VoidCallback onTap;

  /// 计划角标，例如更划算。
  final String? badge;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.cyan.withValues(alpha: 0.10)
                  : Colors.white.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isSelected ? AppColors.cyan : Colors.white24,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  isSelected
                      ? Icons.radio_button_checked_rounded
                      : Icons.radio_button_off_rounded,
                  color: isSelected ? const Color(0xFF5CA8FF) : Colors.white54,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          color: Colors.white60,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      price,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      cadence,
                      style: const TextStyle(
                        color: Colors.white60,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (badge != null)
            Positioned(
              top: -10,
              right: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.amber,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  badge!,
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ManageRow extends StatelessWidget {
  const _ManageRow({required this.label, required this.value});

  /// 管理行左侧名称，例如当前方案或到期时间。
  final String label;

  /// 管理行右侧值。
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Colors.white24)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white)),
          Text(value, style: const TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }
}

class _FooterLinks extends StatelessWidget {
  const _FooterLinks({required this.localizations});

  /// 底部法律与恢复购买入口文案。
  final AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Text(
          localizations.privacyPolicy,
          style: const TextStyle(color: Colors.white54, fontSize: 12),
        ),
        Text(
          localizations.termsOfService,
          style: const TextStyle(color: Colors.white54, fontSize: 12),
        ),
        Text(
          localizations.restorePurchase,
          style: const TextStyle(color: Colors.white54, fontSize: 12),
        ),
      ],
    );
  }
}

class _CloseButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return IconButton.filled(
      onPressed: () => context.pop(),
      style: IconButton.styleFrom(
        backgroundColor: Colors.white.withValues(alpha: 0.12),
      ),
      icon: const Icon(Icons.close_rounded, color: Colors.white),
    );
  }
}
