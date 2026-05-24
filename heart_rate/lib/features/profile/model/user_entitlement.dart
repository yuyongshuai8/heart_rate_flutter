import 'subscription_state.dart';

/// 用户权益模型。匿名账户与支付订阅绑定关系后续由 Go 服务端维护。
class UserEntitlement {
  const UserEntitlement({
    required this.subscriptionState,
    required this.remainingFreeReports,
    this.usedFreeReports = 0,
    this.proExpiresAt,
  });

  final SubscriptionState subscriptionState;

  /// 当前匿名账号剩余的免费成功报告次数。
  final int remainingFreeReports;

  /// 当前匿名账号已消耗的免费报告次数，用于服务端风控和权益展示。
  final int usedFreeReports;

  /// Pro 到期时间；非 Pro 或未购买状态下通常为空。
  final DateTime? proExpiresAt;

  /// 是否拥有有效 Pro 权益。
  bool get isPro => subscriptionState == SubscriptionState.active;

  /// 是否允许发起日常测量；免费次数用完后应进入支付页。
  bool get canUseDailyMeasurement => isPro || remainingFreeReports > 0;

  /// 是否允许发起深度测量；当前产品规则仅 Pro 开放。
  bool get canUseDeepMeasurement => isPro;

  /// 将 Go API 的权益字段转换为 App 内部模型。
  factory UserEntitlement.fromJson(Map<String, dynamic> json) {
    return UserEntitlement(
      subscriptionState: _parseSubscriptionState(
        json['subscriptionStatus'] as String?,
      ),
      remainingFreeReports: json['remainingFreeReports'] as int? ?? 0,
      usedFreeReports: json['usedFreeReports'] as int? ?? 0,
      proExpiresAt: _parseDate(json['proExpiresAt'] as String?),
    );
  }

  /// 将服务端订阅状态字符串映射为 App 内部枚举，未知状态按未购买处理。
  static SubscriptionState _parseSubscriptionState(String? value) {
    return switch (value) {
      'active' => SubscriptionState.active,
      'expired' => SubscriptionState.expired,
      _ => SubscriptionState.neverPurchased,
    };
  }

  /// 解析服务端 ISO8601 到期时间；空值或非法值返回 null。
  static DateTime? _parseDate(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }
    return DateTime.tryParse(value);
  }
}
