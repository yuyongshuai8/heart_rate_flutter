import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../../l10n/generated/app_localizations.dart';

/// 测量准备页，承载测量前提示，避免首页信息过载。
class MeasurementPreparePage extends StatelessWidget {
  const MeasurementPreparePage({super.key});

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
              _DarkTopBar(
                title: localizations.measurementPreparation,
                subtitle: localizations.dailyMeasurementDuration,
              ),
              const Spacer(),
              Container(
                width: 174,
                height: 174,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white24),
                  color: Colors.white.withValues(alpha: 0.08),
                ),
                child: const Icon(
                  Icons.camera_alt_outlined,
                  color: Colors.white70,
                  size: 54,
                ),
              ),
              const SizedBox(height: 22),
              Text(
                localizations.keepStill,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                localizations.measurementTip,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70, height: 1.5),
              ),
              const Spacer(),
              _InfoPanel(localizations: localizations),
              const SizedBox(height: 14),
              GradientButton(
                label: localizations.openCameraAndStart,
                onPressed: () => context.push('/measurement/camera'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoPanel extends StatelessWidget {
  const _InfoPanel({required this.localizations});

  /// 当前界面的多语言文案入口，确保准备提示不出现硬编码文本。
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
          _InfoRow(label: localizations.dailyMeasurement, value: '75s'),
          const SizedBox(height: 10),
          _InfoRow(
            label: localizations.captureProgress,
            value: localizations.minimumDuration45s,
          ),
          const SizedBox(height: 10),
          _InfoRow(
            label: localizations.freeReportsLeft(3),
            value: localizations.deductSuccessOnly,
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  /// 左侧说明项，例如测量模式、采集进度或权益说明。
  final String label;

  /// 右侧强调值，例如目标秒数、最短时长或扣次规则。
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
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
    );
  }
}

class _DarkTopBar extends StatelessWidget {
  const _DarkTopBar({required this.title, required this.subtitle});

  /// 顶部导航标题，跟随当前界面语言展示。
  final String title;

  /// 标题下方的模式说明，帮助用户确认当前准备进入的测量类型。
  final String subtitle;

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
        const SizedBox(width: 48),
      ],
    );
  }
}
