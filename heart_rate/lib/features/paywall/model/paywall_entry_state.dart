/// 支付页入口状态，决定页面标题、按钮和管理信息。
enum PaywallEntryState {
  /// 当前不是 Pro，支付页展示订阅购买方案。
  notPro,

  /// 当前已是 Pro，支付页展示权益和到期管理信息。
  active,

  /// 当前订阅已过期，支付页优先展示恢复购买路径。
  expired,
}
