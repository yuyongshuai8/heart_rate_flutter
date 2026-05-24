/// 当前订阅状态。真实支付接入后由 StoreKit / Google Play 与服务端共同确认。
enum SubscriptionState {
  /// 从未购买过 Pro，支付入口展示“获取专业版”。
  neverPurchased,

  /// 订阅仍在有效期内，可使用深度测量和完整报告。
  active,

  /// 曾经购买过但已过期，支付入口展示“恢复购买Pro”。
  expired,
}
