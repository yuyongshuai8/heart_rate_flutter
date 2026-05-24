import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/stress_range_bar.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../measurement/model/measurement_mode.dart';
import '../model/wellness_report.dart';
import '../viewmodel/report_history_view_model.dart';

part 'report_detail_advice.dart';
part 'report_detail_components.dart';

/// 报告详情页。日常报告轻量展示，深度报告额外展示趋势图和专业指标。
class ReportDetailPage extends StatelessWidget {
  const ReportDetailPage({super.key, required this.reportId});

  /// 报告 ID，来自记录列表或分析完成后的路由参数。
  final String reportId;

  @override
  Widget build(BuildContext context) {
    final report = context.watch<ReportHistoryViewModel>().findReport(reportId);
    final localizations = AppLocalizations.of(context)!;

    if (report == null) {
      return Scaffold(body: Center(child: Text(localizations.noDailyRecords)));
    }

    return Scaffold(
      backgroundColor: AppColors.dark,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 26),
          children: [
            _TopBar(title: localizations.reportDetail),
            const SizedBox(height: 12),
            _HeroReportCard(report: report),
            _SummaryCard(report: report),
            if (report.mode == MeasurementMode.deep) ...[
              _ChartCard(title: localizations.rriTrend, color: AppColors.cyan),
              _ChartCard(
                title: localizations.stressLoadTrend,
                color: AppColors.coral,
              ),
            ],
            _MetricGrid(report: report),
            const SizedBox(height: 8),
            Text(
              report.mode == MeasurementMode.deep
                  ? localizations.deepMetrics
                  : localizations.detailEvaluation,
              style: _sectionStyle,
            ),
            _DetailItems(report: report),
            const SizedBox(height: 8),
            Text(localizations.lifestyleAdvice, style: _sectionStyle),
            const _AdviceList(),
          ],
        ),
      ),
    );
  }

  static const _sectionStyle = TextStyle(
    color: Colors.white,
    fontSize: 16,
    fontWeight: FontWeight.w900,
  );
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.title});

  /// 页面标题，右侧保持留空以满足当前详情页导航规范。
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(
            Icons.chevron_left_rounded,
            color: Colors.white,
            size: 32,
          ),
        ),
        Expanded(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        const SizedBox(width: 48),
      ],
    );
  }
}

class _HeroReportCard extends StatelessWidget {
  const _HeroReportCard({required this.report});

  /// 报告核心数据，用于渲染压力分、等级和区间进度条。
  final WellnessReport report;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: _darkCardDecoration(),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _modeLine(localizations, report),
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _title(localizations, report),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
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
                      fontSize: 54,
                      height: 0.95,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    localizations.stressScore,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(localizations.calm, style: _rangeLabelStyle),
              Text(localizations.balanced, style: _rangeLabelStyle),
              Text(localizations.elevated, style: _rangeLabelStyle),
            ],
          ),
          StressRangeBar(score: report.stressScore),
        ],
      ),
    );
  }

  /// 构造顶部模式与时间说明，后续会替换为报告真实创建时间。
  String _modeLine(AppLocalizations localizations, WellnessReport report) {
    return report.mode == MeasurementMode.deep
        ? '${localizations.deepMeasurement} · 2026-05-23 22:18'
        : '${localizations.dailyMeasurement} · 2026-05-24 09:42';
  }

  /// 根据压力分生成总体状态标题，避免使用医疗或诊断表达。
  String _title(AppLocalizations localizations, WellnessReport report) {
    if (report.stressScore >= 67) {
      return localizations.stressLoadElevated;
    }
    if (report.stressScore < 34) {
      return localizations.stressLow;
    }
    return localizations.stressBalanced;
  }

  static const _rangeLabelStyle = TextStyle(
    color: Colors.white60,
    fontSize: 11,
  );
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.report});

  /// 当前报告，决定显示日常版还是深度版总体评价。
  final WellnessReport report;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return _DarkCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(localizations.overallSummary, style: _cardTitle),
          const SizedBox(height: 8),
          Text(
            report.mode == MeasurementMode.deep
                ? localizations.deepSummaryText
                : localizations.dailySummaryText,
            style: _cardBody,
          ),
        ],
      ),
    );
  }
}

class _MetricGrid extends StatelessWidget {
  const _MetricGrid({required this.report});

  /// 当前报告，日常报告和深度报告会映射为不同核心指标。
  final WellnessReport report;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final items = report.mode == MeasurementMode.deep
        ? [
            _MetricData(
              Icons.favorite_rounded,
              '${report.averageBpm}',
              localizations.averageBpm,
            ),
            _MetricData(
              Icons.show_chart_rounded,
              '${report.rmssd}',
              localizations.rmssd,
            ),
            _MetricData(
              Icons.trending_up_rounded,
              '${report.sympatheticLoad}',
              localizations.sympatheticLoad,
            ),
          ]
        : [
            _MetricData(
              Icons.monitor_heart_rounded,
              '${report.stressScore}',
              localizations.stressScore,
            ),
            _MetricData(
              Icons.spa_rounded,
              '${report.recoveryScore}',
              localizations.recoveryScore,
            ),
            _MetricData(
              Icons.balance_rounded,
              '${report.balanceScore}',
              localizations.balanceEvaluation.split(' ').first,
            ),
          ];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          for (var index = 0; index < items.length; index++) ...[
            Expanded(child: _MetricCard(data: items[index])),
            if (index != items.length - 1) const SizedBox(width: 9),
          ],
        ],
      ),
    );
  }
}

class _MetricData {
  const _MetricData(this.icon, this.value, this.label);

  /// 指标图标。
  final IconData icon;

  /// 指标数值。
  final String value;

  /// 指标名称。
  final String label;
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.data});

  /// 单个核心指标展示数据。
  final _MetricData data;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 112),
      padding: const EdgeInsets.all(12),
      decoration: _darkCardDecoration(),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(11),
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.cyan],
              ),
            ),
            child: Icon(data.icon, color: Colors.white, size: 20),
          ),
          const SizedBox(height: 10),
          Text(
            data.value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            data.label,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}

class _DetailItems extends StatelessWidget {
  const _DetailItems({required this.report});

  /// 当前报告，决定细项评价列表的数量和专业程度。
  final WellnessReport report;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final items = report.mode == MeasurementMode.deep
        ? [
            _DetailData(
              localizations.averageRri,
              '${report.averageRri} ms',
              0.58,
              AppColors.cyan,
              localizations.averageRriEvaluation,
            ),
            _DetailData(
              localizations.rmssd,
              '${report.rmssd} ms',
              0.38,
              AppColors.amber,
              localizations.rmssdEvaluation,
            ),
            _DetailData(
              localizations.rhythmStability,
              '${report.rhythmStability}',
              0.64,
              AppColors.amber,
              localizations.rhythmStabilityEvaluation,
            ),
            _DetailData(
              localizations.parasympatheticActivity,
              '${report.parasympatheticActivity}',
              0.52,
              AppColors.cyan,
              localizations.parasympatheticEvaluation,
            ),
            _DetailData(
              localizations.sympatheticLoad,
              '${report.sympatheticLoad}',
              0.68,
              AppColors.coral,
              localizations.sympatheticLoadEvaluation,
            ),
          ]
        : [
            _DetailData(
              localizations.averageBpm,
              '${report.averageBpm} BPM',
              0.62,
              AppColors.cyan,
              localizations.averageHeartRateEvaluation,
            ),
            _DetailData(
              localizations.recoveryScore,
              '${report.recoveryScore}',
              0.76,
              AppColors.emerald,
              localizations.recoveryEvaluation,
            ),
            _DetailData(
              localizations.signalQuality,
              '${report.signalQuality}',
              0.89,
              AppColors.blue,
              localizations.signalQualityEvaluation,
            ),
            _DetailData(
              localizations.confidence,
              '${report.confidence}',
              0.86,
              AppColors.blue,
              localizations.signalQualityEvaluation,
            ),
          ];

    return Column(
      children: [for (final item in items) _DetailItem(data: item)],
    );
  }
}

class _DetailData {
  const _DetailData(
    this.title,
    this.value,
    this.progress,
    this.color,
    this.description,
  );

  /// 细项指标标题。
  final String title;

  /// 细项指标值，包含单位时直接拼接展示。
  final String value;

  /// 细项进度比例，范围为 0 到 1。
  final double progress;

  /// 细项进度强调色。
  final Color color;

  /// 细项评价说明，用于解释该指标对压力状态的参考意义。
  final String description;
}

class _DetailItem extends StatelessWidget {
  const _DetailItem({required this.data});

  /// 细项卡片展示数据。
  final _DetailData data;

  @override
  Widget build(BuildContext context) {
    return _DarkCard(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(data.title, style: _cardTitle),
              Text(
                data.value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: data.progress,
            minHeight: 7,
            color: data.color,
            backgroundColor: Colors.white.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(999),
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(data.description, style: _cardBody),
          ),
        ],
      ),
    );
  }
}
