import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../model/measurement_mode.dart';
import '../model/measurement_phase.dart';
import '../model/measurement_session.dart';
import '../viewmodel/measurement_flow_view_model.dart';

/// 摄像头测量页。当前使用 mock 状态机串通采集、暂停、完成和跳转分析页。
class CameraMeasurementPage extends StatefulWidget {
  const CameraMeasurementPage({super.key, required this.mode});

  /// 当前采集模式，决定时长、深度权限和文案。
  final MeasurementMode mode;

  @override
  State<CameraMeasurementPage> createState() => _CameraMeasurementPageState();
}

class _CameraMeasurementPageState extends State<CameraMeasurementPage> {
  late MeasurementFlowViewModel _viewModel;
  bool _didAttachListener = false;
  bool _didNavigateToAnalyzing = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      _viewModel = context.read<MeasurementFlowViewModel>();
      _viewModel.startSession(widget.mode);
      _viewModel.addListener(_handleViewModelChanged);
      _didAttachListener = true;
    });
  }

  @override
  void dispose() {
    if (_didAttachListener) {
      _viewModel.removeListener(_handleViewModelChanged);
    }
    super.dispose();
  }

  void _handleViewModelChanged() {
    final session = _viewModel.session;
    if (_didNavigateToAnalyzing) {
      return;
    }
    if (session.phase != MeasurementPhase.completed) {
      return;
    }

    _didNavigateToAnalyzing = true;
    if (!mounted) {
      return;
    }
    context.go('/measurement/analyzing', extra: widget.mode);
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final session = context.watch<MeasurementFlowViewModel>().session;

    return Scaffold(
      backgroundColor: AppColors.dark,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
          child: Column(
            children: [
              _MeasureTopBar(
                title: _titleForPhase(localizations, session.phase),
                subtitle: widget.mode == MeasurementMode.deep
                    ? localizations.deepMeasurement
                    : localizations.dailyMeasurement,
                onBack: () {
                  context.read<MeasurementFlowViewModel>().stopSession();
                  context.pop();
                },
                onStop: () {
                  context.read<MeasurementFlowViewModel>().stopSession();
                  context.pop();
                },
              ),
              const Spacer(),
              _CameraPulsePreview(session: session),
              const SizedBox(height: 18),
              Text(
                _statusText(localizations, session.phase),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _hintText(localizations, session.phase),
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70, height: 1.45),
              ),
              const Spacer(),
              _SignalPanel(session: session, localizations: localizations),
            ],
          ),
        ),
      ),
    );
  }

  String _titleForPhase(
    AppLocalizations localizations,
    MeasurementPhase phase,
  ) {
    return switch (phase) {
      MeasurementPhase.idle => localizations.searchingSignal,
      MeasurementPhase.searching => localizations.searchingSignal,
      MeasurementPhase.capturing => localizations.capturing,
      MeasurementPhase.paused => localizations.measurementPaused,
      MeasurementPhase.completed => localizations.generatingReport,
      MeasurementPhase.failed => localizations.signalInterrupted,
    };
  }

  String _statusText(AppLocalizations localizations, MeasurementPhase phase) {
    return switch (phase) {
      MeasurementPhase.idle => localizations.coverCamera,
      MeasurementPhase.searching => localizations.coverCamera,
      MeasurementPhase.capturing => localizations.stableSignal,
      MeasurementPhase.paused => localizations.signalInterrupted,
      MeasurementPhase.completed => localizations.generatingReport,
      MeasurementPhase.failed => localizations.signalInterrupted,
    };
  }

  String _hintText(AppLocalizations localizations, MeasurementPhase phase) {
    return switch (phase) {
      MeasurementPhase.idle => localizations.coverCameraHint,
      MeasurementPhase.searching => localizations.coverCameraHint,
      MeasurementPhase.capturing => localizations.measurementTip,
      MeasurementPhase.paused => localizations.pauseCountdown,
      MeasurementPhase.completed => localizations.generatingReportDescription,
      MeasurementPhase.failed => localizations.positionHint,
    };
  }
}

class _MeasureTopBar extends StatelessWidget {
  const _MeasureTopBar({
    required this.title,
    required this.subtitle,
    required this.onBack,
    required this.onStop,
  });

  /// 导航栏主标题。
  final String title;

  /// 顶部副标题，展示当前测量模式。
  final String subtitle;

  /// 返回上一页行为。
  final VoidCallback onBack;

  /// 停止当前测量行为。
  final VoidCallback onStop;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: onBack,
          icon: const Icon(
            Icons.chevron_left_rounded,
            color: Colors.white,
            size: 32,
          ),
        ),
        Expanded(
          child: Column(
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 17,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(color: Colors.white60, fontSize: 11),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: onStop,
          icon: const Icon(Icons.stop_rounded, color: Colors.white),
        ),
      ],
    );
  }
}

class _CameraPulsePreview extends StatelessWidget {
  const _CameraPulsePreview({required this.session});

  /// 当前测量会话快照。
  final MeasurementSession session;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      height: 180,
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: SweepGradient(
          stops: [
            session.progress.clamp(0.18, 0.82),
            session.progress.clamp(0.18, 0.82),
          ],
          colors: [
            session.phase == MeasurementPhase.paused
                ? AppColors.amber
                : AppColors.cyan,
            Colors.white.withValues(alpha: 0.14),
          ],
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: session.phase == MeasurementPhase.capturing
                ? const [
                    Color(0xFFFFBCA8),
                    Color(0xFFDD6D5C),
                    Color(0xFF5B2823),
                  ]
                : const [
                    Color(0xFFEAB795),
                    Color(0xFF263D3B),
                    Color(0xFF0A211F),
                  ],
          ),
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.black.withValues(
              alpha: session.phase == MeasurementPhase.capturing ? 0.26 : 0.42,
            ),
          ),
          child: Center(child: _centerContent(context)),
        ),
      ),
    );
  }

  Widget _centerContent(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    switch (session.phase) {
      case MeasurementPhase.idle:
      case MeasurementPhase.searching:
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            localizations.coverCameraHint,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
            ),
          ),
        );
      case MeasurementPhase.capturing:
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '${session.realTimeBpm}',
              style: const TextStyle(
                color: Color(0xFFFFB7A8),
                fontSize: 52,
                height: 0.96,
                fontWeight: FontWeight.w900,
              ),
            ),
            Text(
              localizations.realTimeBpm,
              style: const TextStyle(color: Colors.white70),
            ),
          ],
        );
      case MeasurementPhase.paused:
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.pause_circle_outline_rounded,
                color: Colors.white,
                size: 48,
              ),
              const SizedBox(height: 8),
              Text(
                '${session.pauseCountdown}s',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        );
      case MeasurementPhase.completed:
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            localizations.generatingReport,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
            ),
          ),
        );
      case MeasurementPhase.failed:
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            localizations.signalInterrupted,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
            ),
          ),
        );
    }
  }
}

class _SignalPanel extends StatelessWidget {
  const _SignalPanel({required this.session, required this.localizations});

  /// 当前测量会话。
  final MeasurementSession session;

  /// 测量页多语言入口。
  final AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    final requiredRri = session.mode == MeasurementMode.deep ? 40 : 18;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        children: [
          _SignalRow(
            label: localizations.captureProgress,
            value: '${session.elapsedSeconds} / ${session.totalSeconds}s',
            progress: session.progress,
            color: session.phase == MeasurementPhase.paused
                ? AppColors.amber
                : AppColors.cyan,
          ),
          const SizedBox(height: 12),
          _SignalRow(
            label: localizations.signalStrength,
            value: session.signalStrength <= 0
                ? localizations.notDetected
                : '${session.signalStrength}',
            progress: session.signalStrength / 100,
            color: session.phase == MeasurementPhase.paused
                ? AppColors.amber
                : AppColors.emerald,
          ),
          const SizedBox(height: 12),
          _SignalRow(
            label: localizations.validRri,
            value: '${session.validRriCount} / $requiredRri',
            progress: session.validRriCount / requiredRri,
            color: session.phase == MeasurementPhase.paused
                ? AppColors.amber
                : AppColors.blue,
          ),
        ],
      ),
    );
  }
}

class _SignalRow extends StatelessWidget {
  const _SignalRow({
    required this.label,
    required this.value,
    required this.progress,
    required this.color,
  });

  /// 指标名称。
  final String label;

  /// 指标值。
  final String value;

  /// 进度比例。
  final double progress;

  /// 强调色。
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(color: Colors.white70)),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: progress.clamp(0, 1),
          minHeight: 7,
          color: color,
          backgroundColor: Colors.white.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(999),
        ),
      ],
    );
  }
}
