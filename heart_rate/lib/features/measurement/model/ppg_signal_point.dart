/// 预处理后的 PPG 信号点，保存原始值、滤波值和归一化结果。
class PpgSignalPoint {
  const PpgSignalPoint({
    required this.timestamp,
    required this.rawValue,
    required this.filteredValue,
    required this.normalizedValue,
  });

  /// 对应的采样时间。
  final DateTime timestamp;

  /// 原始红通道值。
  final double rawValue;

  /// 5 点移动平均后的值。
  final double filteredValue;

  /// 归一化后的值，范围为 0 到 1。
  final double normalizedValue;
}
