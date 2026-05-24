import '../../../core/network/api_client.dart';
import '../../../core/network/api_endpoints.dart';
import '../../profile/model/user_entitlement.dart';

/// 支付仓库。客户端负责提交平台交易凭证，最终 Pro 权益以服务端校验结果为准。
abstract class PaywallRepository {
  /// 校验平台购买凭证，并返回服务端确认后的权益。
  Future<UserEntitlement> verifyPurchase({
    required String platform,
    required String transactionPayload,
  });

  /// 恢复当前 Apple ID / Google 账号已有订阅，并返回对应权益。
  Future<UserEntitlement> restorePurchase({required String platform});
}

/// 当前阶段的支付 mock，不改变现有 UI 行为。
class MockPaywallRepository implements PaywallRepository {
  /// mock 阶段不允许误认为已完成支付接入。
  @override
  Future<UserEntitlement> verifyPurchase({
    required String platform,
    required String transactionPayload,
  }) {
    throw UnimplementedError('StoreKit / Google Play is not connected yet.');
  }

  /// mock 阶段不允许误认为已完成恢复购买接入。
  @override
  Future<UserEntitlement> restorePurchase({required String platform}) {
    throw UnimplementedError('StoreKit / Google Play is not connected yet.');
  }
}

/// Go API 支付仓库。后续接入 StoreKit / Google Play 后启用。
class ApiPaywallRepository implements PaywallRepository {
  ApiPaywallRepository(this._apiClient);

  /// Go API 客户端。
  final ApiClient _apiClient;

  /// 调用购买校验接口；服务端负责校验 Apple / Google 凭证真实性。
  @override
  Future<UserEntitlement> verifyPurchase({
    required String platform,
    required String transactionPayload,
  }) {
    return _apiClient.postData<UserEntitlement>(
      ApiEndpoints.verifyPurchase,
      body: {'platform': platform, 'transactionPayload': transactionPayload},
      parseData: _parseEntitlement,
    );
  }

  /// 调用恢复购买接口；服务端按平台账号迁移 Pro 权益到当前匿名账号。
  @override
  Future<UserEntitlement> restorePurchase({required String platform}) {
    return _apiClient.postData<UserEntitlement>(
      ApiEndpoints.restorePurchase,
      body: {'platform': platform},
      parseData: _parseEntitlement,
    );
  }

  /// 解析服务端返回的权益模型。
  UserEntitlement _parseEntitlement(Object? json) {
    final map = json as Map<String, dynamic>;
    return UserEntitlement.fromJson(map);
  }
}
