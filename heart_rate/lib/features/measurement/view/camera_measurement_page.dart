import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../l10n/generated/app_localizations.dart';

/// 摄像头测量页占位实现。真实 PPG 采样后续接入 camera image stream。
class CameraMeasurementPage extends StatefulWidget {
  const CameraMeasurementPage({super.key});

  @override
  State<CameraMeasurementPage> createState() => _CameraMeasurementPageState();
}

class _CameraMeasurementPageState extends State<CameraMeasurementPage> {
  /// 当前 mock 测量状态；后续会由真实手指检测和采集状态机驱动。
  bool _isCapturing = true;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.dark,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
          child: Column(
            children: [
              _MeasureTopBar(
                title: _isCapturing
                    ? localizations.capturing
                    : localizations.adjustPosition,
                subtitle: localizations.dailyMeasurement,
                onBack: () => context.pop(),
                onStop: () => context.pop(),
              ),
              const Spacer(),
              _CameraPulsePreview(isCapturing: _isCapturing),
              const SizedBox(height: 18),
              Text(
                _isCapturing
                    ? localizations.stableSignal
                    : localizations.weakSignal,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _isCapturing
                    ? localizations.measurementTip
                    : localizations.positionHint,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70, height: 1.45),
              ),
              const Spacer(),
              _SignalPanel(
                isCapturing: _isCapturing,
                localizations: localizations,
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => setState(() => _isCapturing = !_isCapturing),
                child: Text(
                  _isCapturing
                      ? localizations.adjustPosition
                      : localizations.capturing,
                  style: const TextStyle(
                    color: AppColors.cyan,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => context.go('/measurement/analyzing'),
                child: Text(
                  localizations.generatingReport,
                  style: const TextStyle(color: Colors.white70),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MeasureTopBar extends StatelessWidget {
  const _MeasureTopBar({
    required this.title,
    required this.subtitle,
    required this.onBack,
    required this.onStop,
  });

  /// 导航栏主标题，随采集中、调整位置等状态变化。
  final String title;

  /// 当前测量模式说明，例如日常测量或深度测量。
  final String subtitle;

  /// 返回上一页的行为，符合 iOS push 返回习惯。
  final VoidCallback onBack;

  /// 停止当前测量的行为，后续接入真实采集时负责释放相机资源。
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
  const _CameraPulsePreview({required this.isCapturing});

  /// 是否处于稳定采集状态，决定圆环进度和内部提示内容。
  final bool isCapturing;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Container(
      width: 180,
      height: 180,
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: SweepGradient(
          stops: [isCapturing ? 0.68 : 0.18, isCapturing ? 0.68 : 0.18],
          colors: [
            isCapturing ? AppColors.cyan : AppColors.amber,
            Colors.white.withValues(alpha: 0.14),
          ],
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: isCapturing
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
            color: Colors.black.withValues(alpha: isCapturing ? 0.26 : 0.42),
          ),
          child: Center(
            child: isCapturing
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        '74',
                        style: TextStyle(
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
                  )
                : Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      localizations.positionNotAccurate,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

class _SignalPanel extends StatelessWidget {
  const _SignalPanel({required this.isCapturing, required this.localizations});

  /// 当前是否已识别到稳定手指覆盖，用于切换采集进度和校准提示。
  final bool isCapturing;

  /// 测量页本地化文案入口，避免面板内容写死。
  final AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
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
            label: isCapturing
                ? localizations.captureProgress
                : localizations.fingerCoverage,
            value: isCapturing ? '51 / 75s' : localizations.notDetected,
            progress: isCapturing ? 0.68 : 0.43,
            color: isCapturing ? AppColors.cyan : AppColors.amber,
          ),
          const SizedBox(height: 12),
          _SignalRow(
            label: isCapturing
                ? localizations.signalStrength
                : localizations.stableFrames,
            value: isCapturing ? localizations.good : '5 / 12',
            progress: isCapturing ? 0.82 : 0.42,
            color: isCapturing ? AppColors.emerald : AppColors.amber,
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                localizations.validRri,
                style: const TextStyle(color: Colors.white70),
              ),
              const Text(
                '22',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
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

  /// 当前信号指标名称，例如采集进度、信号强度或稳定帧数。
  final String label;

  /// 指标的展示值，可能是秒数、质量文本或帧数。
  final String value;

  /// 进度条比例，范围为 0 到 1。
  final double progress;

  /// 进度条强调色，用于区分正常、提醒和风险状态。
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
          value: progress,
          minHeight: 7,
          color: color,
          backgroundColor: Colors.white.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(999),
        ),
      ],
    );
  }
}
