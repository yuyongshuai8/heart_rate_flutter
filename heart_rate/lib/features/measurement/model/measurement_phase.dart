/// 测量采集阶段，用于描述从找手指到生成报告的整条状态机。
enum MeasurementPhase {
  /// 尚未开始测量。
  idle,

  /// 正在寻找稳定手指覆盖。
  searching,

  /// 已锁定手指，正在正式采集。
  capturing,

  /// 已检测到短暂中断，等待用户重新放回手指。
  paused,

  /// 采集已完成，正在进入分析或保存流程。
  completed,

  /// 本次测量失败或被用户手动停止。
  failed,
}
