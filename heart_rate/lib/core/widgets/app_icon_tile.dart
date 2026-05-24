import 'package:flutter/material.dart';

/// 统一的圆角图标容器，用于设置页、指标卡和空状态。
class AppIconTile extends StatelessWidget {
  const AppIconTile({
    super.key,
    required this.icon,
    required this.foreground,
    required this.background,
    this.size = 34,
  });

  /// 展示的 Material 图标。
  final IconData icon;

  /// 图标前景色。
  final Color foreground;

  /// 图标容器背景色。
  final Color background;

  /// 图标容器边长。
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, color: foreground, size: size * 0.56),
    );
  }
}
