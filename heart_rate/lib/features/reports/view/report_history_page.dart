import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/stress_range_bar.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../measurement/model/measurement_mode.dart';
import '../model/report_level.dart';
import '../model/wellness_report.dart';
import '../viewmodel/report_history_view_model.dart';

/// 检测记录页，使用文字 Tab 过滤全部、日常和深度报告。
class ReportHistoryPage extends StatefulWidget {
  const ReportHistoryPage({super.key});

  @override
  State<ReportHistoryPage> createState() => _ReportHistoryPageState();
}

class _ReportHistoryPageState extends State<ReportHistoryPage> {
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
    final viewModel = context.watch<ReportHistoryViewModel>();
    final reports = viewModel.reports;

    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 14),
          Text(
            localizations.recordsTitle,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 14),
          _FilterTabs(viewModel: viewModel),
          Expanded(
            child: Container(
              color: const Color(0xFFEEF4F6),
              child: reports.isEmpty
                  ? _EmptyRecords(localizations: localizations)
                  : ListView.separated(
                      padding: const EdgeInsets.all(18),
                      itemBuilder: (context, index) {
                        final report = reports[index];
                        return _ReportCell(report: report);
                      },
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 12),
                      itemCount: reports.length,
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterTabs extends StatelessWidget {
  const _FilterTabs({required this.viewModel});

  /// 记录列表 ViewModel，负责当前筛选条件和报告数据。
  final ReportHistoryViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _FilterTab(
            label: localizations.all,
            isSelected: viewModel.filterMode == null,
            onTap: () => viewModel.setFilterMode(null),
          ),
          _FilterTab(
            label: localizations.daily,
            isSelected: viewModel.filterMode == MeasurementMode.daily,
            onTap: () => viewModel.setFilterMode(MeasurementMode.daily),
          ),
          _FilterTab(
            label: localizations.deep,
            isSelected: viewModel.filterMode == MeasurementMode.deep,
            onTap: () => viewModel.setFilterMode(MeasurementMode.deep),
          ),
        ],
      ),
    );
  }
}

class _FilterTab extends StatelessWidget {
  const _FilterTab({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  /// Tab 展示文案，例如全部、日常、深度。
  final String label;

  /// 当前 Tab 是否被选中，用于控制文字和下划线高亮。
  final bool isSelected;

  /// 切换筛选条件的点击回调。
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Column(
          children: [
            Text(
              label,
              style: TextStyle(
                color: isSelected ? AppColors.primary : AppColors.subtle,
                fontSize: 15,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 8),
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: isSelected ? 34 : 0,
              height: 4,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.cyan],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReportCell extends StatelessWidget {
  const _ReportCell({required this.report});

  /// 当前列表项对应的报告数据，点击后进入详情页。
  final WellnessReport report;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () => context.push('/reports/${report.id}'),
      child: Container(
        padding: const EdgeInsets.all(14),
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
                        '${_modeName(localizations, report.mode)} · ${_levelName(localizations, report.level)}',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _formatDate(report.createdAt),
                        style: const TextStyle(
                          color: AppColors.muted,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  '${report.stressScore}',
                  style: TextStyle(
                    color: report.level.color,
                    fontSize: 32,
                    height: 1,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(localizations.calm, style: _labelStyle),
                Text(localizations.balanced, style: _labelStyle),
                Text(localizations.elevated, style: _labelStyle),
              ],
            ),
            StressRangeBar(score: report.stressScore),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${localizations.confidence} ${report.confidence}',
                  style: const TextStyle(color: AppColors.muted, fontSize: 11),
                ),
                Text(
                  localizations.viewDetail,
                  style: const TextStyle(color: AppColors.muted, fontSize: 11),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// 将测量模式转换为列表里展示的本地化名称。
  String _modeName(AppLocalizations localizations, MeasurementMode mode) {
    return mode == MeasurementMode.deep
        ? localizations.deepMeasurement
        : localizations.dailyMeasurement;
  }

  /// 将压力等级转换为列表里展示的本地化状态名称。
  String _levelName(AppLocalizations localizations, ReportLevel level) {
    return switch (level) {
      ReportLevel.calm => localizations.calm,
      ReportLevel.balanced => localizations.balanced,
      ReportLevel.elevated => localizations.elevated,
    };
  }

  /// 统一列表时间格式，后续可替换为 intl 的地区化格式。
  String _formatDate(DateTime date) {
    return '${date.year}-${_two(date.month)}-${_two(date.day)} ${_two(date.hour)}:${_two(date.minute)}';
  }

  /// 将月份、日期、小时和分钟补齐为两位。
  String _two(int value) => value.toString().padLeft(2, '0');

  static const _labelStyle = TextStyle(color: AppColors.subtle, fontSize: 10);
}

class _EmptyRecords extends StatelessWidget {
  const _EmptyRecords({required this.localizations});

  /// 空记录页文案入口，覆盖用户尚未完成任何测量的场景。
  final AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.insights_rounded,
              color: AppColors.primary,
              size: 54,
            ),
            const SizedBox(height: 14),
            Text(
              localizations.noDailyRecords,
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
      ),
    );
  }
}
