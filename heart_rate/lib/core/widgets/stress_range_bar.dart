import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

/// 压力评分分段条，展示平静、平衡、偏高三个区间和当前分值位置。
class StressRangeBar extends StatelessWidget {
  const StressRangeBar({super.key, required this.score, this.height = 10});

  /// 当前压力分，范围会在组件内部限制为 0 到 100。
  final int score;

  /// 分段条高度。
  final double height;

  @override
  Widget build(BuildContext context) {
    final clampedScore = score.clamp(0, 100);

    return LayoutBuilder(
      builder: (context, constraints) {
        final markerLeft = constraints.maxWidth * clampedScore / 100;
        return SizedBox(
          height: 20,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.centerLeft,
            children: [
              Row(
                children: [
                  _Segment(color: AppColors.emerald, height: height),
                  _Segment(color: AppColors.amber, height: height),
                  _Segment(color: AppColors.coral, height: height),
                ],
              ),
              Positioned(
                left: markerLeft - 9,
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0B2F2C),
                    border: Border.all(color: Colors.white, width: 3),
                    shape: BoxShape.circle,
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x3D0B2F2C),
                        blurRadius: 10,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({required this.color, required this.height});

  /// 当前分段颜色。
  final Color color;

  /// 当前分段高度。
  final double height;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.horizontal(
            left: color == AppColors.emerald
                ? const Radius.circular(999)
                : Radius.zero,
            right: color == AppColors.coral
                ? const Radius.circular(999)
                : Radius.zero,
          ),
        ),
      ),
    );
  }
}
