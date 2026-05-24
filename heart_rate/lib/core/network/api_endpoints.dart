/// Go API 路径常量。统一管理路径，避免各仓库散落硬编码字符串。
class ApiEndpoints {
  const ApiEndpoints._();

  /// 匿名会话注册或同步接口。
  static const anonymousSession = '/v1/anonymous/session';

  /// 当前匿名账号权益接口。
  static const entitlement = '/v1/me/entitlement';

  /// 删除当前匿名账号所有服务端数据接口。
  static const deleteAllData = '/v1/me/data';

  /// 报告列表与创建报告接口。
  static const reports = '/v1/reports';

  /// 客服反馈提交接口。
  static const supportTickets = '/v1/support/tickets';

  /// 平台购买凭证校验接口。
  static const verifyPurchase = '/v1/purchases/verify';

  /// 平台恢复购买接口。
  static const restorePurchase = '/v1/purchases/restore';

  /// 单个报告详情接口。
  static String reportDetail(String reportId) => '$reports/$reportId';
}
