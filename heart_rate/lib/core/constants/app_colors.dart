import 'package:flutter/material.dart';

/// 应用全局颜色令牌，统一控制首页、报告、测量和支付页的视觉风格。
class AppColors {
  AppColors._();

  /// 页面浅底色，主要用于列表和我的页背景。
  static const pageBackground = Color(0xFFEEF4F1);

  /// App 默认背景色，偏白但保留轻微冷色调。
  static const appBackground = Color(0xFFFBFEFD);

  /// 标准白色卡片表面。
  static const surface = Color(0xFFFFFFFF);

  /// 浅色辅助表面，用于小指标块或弱层级容器。
  static const softSurface = Color(0xFFF0F7F5);

  /// 主文本颜色。
  static const ink = Color(0xFF102321);

  /// 次级文本颜色。
  static const muted = Color(0xFF60726F);

  /// 更弱的说明文字颜色。
  static const subtle = Color(0xFF8B9B98);

  /// 分割线和描边颜色。
  static const line = Color(0xFFD9E8E4);

  /// 深色页面背景，主要用于测量页、报告详情页和支付页。
  static const dark = Color(0xFF062827);

  /// 深色页面的辅助背景色。
  static const darkAlt = Color(0xFF0A3431);

  /// 品牌主色。
  static const primary = Color(0xFF00A892);

  /// 活力蓝绿色，用于强调进度和深色页按钮。
  static const cyan = Color(0xFF20C7D6);

  /// 偏积极状态色，用于恢复、质量较好等场景。
  static const emerald = Color(0xFF19B978);

  /// 提醒状态色，用于中间压力区间或锁定提示。
  static const amber = Color(0xFFF4B83F);

  /// 风险状态色，用于较高压力和删除数据等操作。
  static const coral = Color(0xFFF45D55);

  /// 信息强调色，用于可信度、信号质量等辅助指标。
  static const blue = Color(0xFF47A7E8);

  /// 主色浅背景。
  static const primarySoft = Color(0xFFE4FAF6);

  /// 提醒色浅背景。
  static const amberSoft = Color(0xFFFFF4D8);

  /// 风险色浅背景。
  static const coralSoft = Color(0xFFFFE8E5);
}
