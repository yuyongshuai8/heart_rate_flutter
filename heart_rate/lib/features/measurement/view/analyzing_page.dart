import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../model/measurement_mode.dart';
import '../viewmodel/measurement_flow_view_model.dart';
import '../../reports/viewmodel/report_history_view_model.dart';

/// 短暂分析状态，测量完成后自动跳转到最新报告详情。
class AnalyzingPage extends StatefulWidget {
  const AnalyzingPage({super.key, required this.mode});

  /// 当前分析的测量模式。
  final MeasurementMode mode;

  @override
  State<AnalyzingPage> createState() => _AnalyzingPageState();
}

class _AnalyzingPageState extends State<AnalyzingPage> {
  @override
  void initState() {
    super.initState();
    unawaited(_generateAndOpenReport());
  }

  /// 生成并保存报告，成功后直接进入刚生成的报告详情。
  Future<void> _generateAndOpenReport() async {
    await Future<void>.delayed(const Duration(milliseconds: 1400));
    if (!mounted) {
      return;
    }

    final measurementViewModel = context.read<MeasurementFlowViewModel>();
    final reportHistoryViewModel = context.read<ReportHistoryViewModel>();
    final report = await measurementViewModel.finishSession();
    final savedReport = await reportHistoryViewModel.saveReport(report);

    if (!mounted) {
      return;
    }
    context.go('/reports/${savedReport.id}');
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 148,
                  height: 148,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: SweepGradient(
                      stops: [0.58, 0.58],
                      colors: [AppColors.primary, AppColors.line],
                    ),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.monitor_heart_rounded,
                      color: AppColors.primary,
                      size: 44,
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                Text(
                  localizations.generatingReport,
                  style: const TextStyle(
                    color: AppColors.ink,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  localizations.generatingReportDescription,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.muted, height: 1.5),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
