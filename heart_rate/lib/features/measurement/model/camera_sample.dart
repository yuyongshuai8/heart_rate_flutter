/// 单帧摄像头采样数据，后续真实 PPG 采样会直接产出该模型。
class CameraSample {
  const CameraSample({
    required this.timestamp,
    required this.redChannelMean,
    required this.greenChannelMean,
    required this.blueChannelMean,
    required this.brightness,
    required this.isFingerDetected,
  });

  /// 采样时间戳。
  final DateTime timestamp;

  /// 红通道平均值。
  final double redChannelMean;

  /// 绿通道平均值。
  final double greenChannelMean;

  /// 蓝通道平均值。
  final double blueChannelMean;

  /// 画面亮度。
  final double brightness;

  /// 当前帧是否识别到手指遮挡。
  final bool isFingerDetected;
}
