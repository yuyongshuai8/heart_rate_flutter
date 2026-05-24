/// 测量模式。日常面向免费体验，深度面向 Pro 完整报告。
enum MeasurementMode {
  /// 日常测量：免费用户可用，目标 75 秒，适合快速压力状态参考。
  daily,

  /// 深度测量：Pro 用户可用，目标 180 秒，适合生成更完整的 HRV 报告。
  deep;

  /// 当前模式的目标有效采集时长，单位秒。
  int get targetSeconds {
    return switch (this) {
      MeasurementMode.daily => 75,
      MeasurementMode.deep => 180,
    };
  }

  /// 当前模式允许生成报告的最短有效采集时长，单位秒。
  int get minimumSeconds {
    return switch (this) {
      MeasurementMode.daily => 45,
      MeasurementMode.deep => 120,
    };
  }
}
