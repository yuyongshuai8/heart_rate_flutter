import '../../../core/network/api_client.dart';
import '../../../core/network/api_endpoints.dart';
import '../model/subscription_state.dart';
import '../model/user_entitlement.dart';

/// 我的模块数据仓库。后续由 Go API 返回真实权益、删除数据结果和匿名账号状态。
abstract class ProfileRepository {
  /// 获取当前匿名账号权益，用于首页、我的页和支付页状态判断。
  Future<UserEntitlement> fetchEntitlement();

  /// 删除当前匿名账号的服务端数据；平台订阅本身不由该接口取消。
  Future<void> deleteAllData();
}

/// 当前 UI 开发阶段使用的权益仓库。
class MockProfileRepository implements ProfileRepository {
  /// 返回免费用户默认权益。
  @override
  Future<UserEntitlement> fetchEntitlement() async {
    return const UserEntitlement(
      subscriptionState: SubscriptionState.neverPurchased,
      remainingFreeReports: 3,
    );
  }

  /// mock 阶段不访问服务端，仅保持流程可调用。
  @override
  Future<void> deleteAllData() async {}
}

/// Go API 权益仓库。接口可用后将注入该实现替换 mock。
class ApiProfileRepository implements ProfileRepository {
  ApiProfileRepository(this._apiClient);

  /// Go API 客户端。
  final ApiClient _apiClient;

  /// 调用权益接口并映射为 App 权益模型。
  @override
  Future<UserEntitlement> fetchEntitlement() {
    return _apiClient.getData<UserEntitlement>(
      ApiEndpoints.entitlement,
      parseData: (json) {
        return UserEntitlement.fromJson(json as Map<String, dynamic>);
      },
    );
  }

  /// 调用删除所有数据接口。
  @override
  Future<void> deleteAllData() {
    return _apiClient.deleteData<void>(
      ApiEndpoints.deleteAllData,
      parseData: (_) {},
    );
  }
}
