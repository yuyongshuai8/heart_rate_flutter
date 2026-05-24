import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

/// 报告压力等级，用于列表、详情和分段条状态表达。
enum ReportLevel {
  /// 平静区间，代表压力负荷较低。
  calm,

  /// 平衡区间，代表压力负荷和恢复状态相对协调。
  balanced,

  /// 偏高区间，代表压力负荷较高，需要关注恢复。
  elevated;

  /// 等级对应的主色，用于分数、进度条和状态强调。
  Color get color {
    return switch (this) {
      ReportLevel.calm => AppColors.emerald,
      ReportLevel.balanced => AppColors.primary,
      ReportLevel.elevated => AppColors.coral,
    };
  }
}
