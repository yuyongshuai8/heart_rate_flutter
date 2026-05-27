import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../../core/widgets/stress_range_bar.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../profile/viewmodel/profile_view_model.dart';
import '../../reports/model/report_level.dart';
import '../../reports/model/wellness_report.dart';
import '../../reports/viewmodel/report_history_view_model.dart';
import '../model/measurement_mode.dart';

/// 测量首页，展示最近一次状态、模式选择和权益提示。
class MeasurementHomePage extends StatefulWidget {
  const MeasurementHomePage({super.key});

  @override
  State<MeasurementHomePage> createState() => _MeasurementHomePageState();
}

class _MeasurementHomePageState extends State<MeasurementHomePage> {
  /// 当前选择的测量模式；非 Pro 用户选择深度测量时会进入支付页。
  MeasurementMode _selectedMode = MeasurementMode.daily;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      context.read<ReportHistoryViewModel>().loadReportsIfNeeded();
    });
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final report = context.watch<ReportHistoryViewModel>().latestReport;
    final entitlement = context.watch<ProfileViewModel>().entitlement;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 20, 18, 24),
        children: [
          Text(
            localizations.today,
            style: const TextStyle(color: AppColors.muted),
          ),
          const SizedBox(height: 4),
          Text(
            localizations.readyToMeasure,
            style: const TextStyle(
              color: AppColors.ink,
              fontSize: 34,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 20),
          if (report == null)
            _EmptySummaryCard(localizations: localizations)
          else
            _LatestReportCard(report: report),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _ModeCard(
                  title: localizations.dailyMeasurement,
                  description: localizations.dailyMeasurementDescription,
                  isSelected: _selectedMode == MeasurementMode.daily,
                  onTap: () =>
                      setState(() => _selectedMode = MeasurementMode.daily),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ModeCard(
                  title: localizations.deepMeasurement,
                  description: localizations.deepMeasurementDescription,
                  isSelected: _selectedMode == MeasurementMode.deep,
                  isLocked: !entitlement.isPro,
                  onTap: () {
                    if (!entitlement.isPro) {
                      context.push('/paywall');
                      return;
                    }
                    setState(() => _selectedMode = MeasurementMode.deep);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          GradientButton(
            label: _selectedMode == MeasurementMode.deep
                ? localizations.startDeepMeasurement
                : localizations.startDailyMeasurement,
            onPressed: () {
              if (_selectedMode == MeasurementMode.deep && !entitlement.isPro) {
                context.push('/paywall');
                return;
              }
              context.push('/measurement/prepare', extra: _selectedMode);
            },
          ),
          const SizedBox(height: 14),
          _EntitlementCard(
            title: entitlement.isPro
                ? localizations.proYearlyActive
                : localizations.anonymousUser,
            value: entitlement.isPro
                ? localizations.proActive
                : localizations.freeReportsLeft(
                    entitlement.remainingFreeReports,
                  ),
          ),
        ],
      ),
    );
  }
}

class _LatestReportCard extends StatelessWidget {
  const _LatestReportCard({required this.report});

  /// 最近一次测量报告，用于首页展示当前压力区间和核心指标。
  final WellnessReport report;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      localizations.lastStatusYesterday,
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _titleForLevel(localizations, report.level),
                      style: const TextStyle(
                        color: AppColors.ink,
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${report.stressScore}',
                    style: TextStyle(
                      color: report.level.color,
                      fontSize: 48,
                      height: 0.95,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    localizations.stressScore,
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          _RangeLabels(localizations: localizations),
          StressRangeBar(score: report.stressScore),
          const SizedBox(height: 12),
          Row(
            children: [
              _MiniStat(
                value: '${report.averageBpm}',
                label: localizations.averageBpm,
              ),
              const SizedBox(width: 8),
              _MiniStat(
                value: '${report.recoveryScore}',
                label: localizations.recoveryScore,
              ),
              const SizedBox(width: 8),
              _MiniStat(
                value: '${report.confidence}',
                label: localizations.confidence,
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 根据压力等级转换为面向用户的状态标题。
  String _titleForLevel(AppLocalizations localizations, ReportLevel level) {
    return switch (level) {
      ReportLevel.calm => localizations.stressLow,
      ReportLevel.balanced => localizations.stressBalanced,
      ReportLevel.elevated => localizations.stressLoadElevated,
    };
  }
}

class _EmptySummaryCard extends StatelessWidget {
  const _EmptySummaryCard({required this.localizations});

  /// 首页空状态文案入口，覆盖用户还没有测量过的场景。
  final AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          const Icon(
            Icons.monitor_heart_outlined,
            color: AppColors.primary,
            size: 48,
          ),
          const SizedBox(height: 12),
          Text(
            localizations.noDailyRecords,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          Text(
            localizations.noDailyRecordsDescription,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.muted, height: 1.45),
          ),
        ],
      ),
    );
  }
}

class _ModeCard extends StatelessWidget {
  const _ModeCard({
    required this.title,
    required this.description,
    required this.isSelected,
    required this.onTap,
    this.isLocked = false,
  });

  /// 模式名称，例如日常测量或深度测量。
  final String title;

  /// 模式说明，解释时长、门槛或报告差异。
  final String description;

  /// 当前模式是否被选中，用于控制高亮边框。
  final bool isSelected;

  /// 当前模式是否因权益不足被锁定。
  final bool isLocked;

  /// 点击模式后的处理逻辑，可能切换模式或跳转支付页。
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 96),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primarySoft : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.line,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                if (isLocked)
                  const Icon(
                    Icons.lock_rounded,
                    color: AppColors.amber,
                    size: 16,
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: const TextStyle(color: AppColors.muted, height: 1.45),
            ),
          ],
        ),
      ),
    );
  }
}

class _EntitlementCard extends StatelessWidget {
  const _EntitlementCard({required this.title, required this.value});

  /// 权益主体说明，例如匿名用户或 Pro 状态。
  final String title;

  /// 权益当前值，例如剩余免费次数或 Pro 生效状态。
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({required this.value, required this.label});

  /// 指标数值，来自最近一次测量报告。
  final String value;

  /// 指标名称，例如平均 BPM、恢复分或可信度。
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.softSurface,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(color: AppColors.muted, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}

class _RangeLabels extends StatelessWidget {
  const _RangeLabels({required this.localizations});

  /// 压力分段标签文案入口，确保区间说明跟随语言切换。
  final AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(localizations.calm, style: _labelStyle),
        Text(localizations.balanced, style: _labelStyle),
        Text(localizations.elevated, style: _labelStyle),
      ],
    );
  }

  static const _labelStyle = TextStyle(color: AppColors.subtle, fontSize: 11);
}

/// 首页浅色卡片统一样式，保证最近状态、空状态和权益卡视觉一致。
BoxDecoration _cardDecoration() {
  return BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(8),
    border: Border.all(color: AppColors.line),
    boxShadow: const [
      BoxShadow(color: Color(0x0F122D2A), blurRadius: 20, offset: Offset(0, 8)),
    ],
  );
}
