import '../../../core/network/api_client.dart';
import '../../../core/network/api_endpoints.dart';

/// 客服反馈仓库。真实服务端接入后提交到 Go 工单接口。
abstract class SupportRepository {
  /// 提交用户反馈内容，服务端会附加匿名账号和设备上下文。
  Future<void> submitTicket({required String message});
}

/// 当前阶段的客服反馈 mock，保持页面流程可用。
class MockSupportRepository implements SupportRepository {
  /// mock 阶段不访问服务端。
  @override
  Future<void> submitTicket({required String message}) async {}
}

/// Go API 客服反馈仓库。
class ApiSupportRepository implements SupportRepository {
  ApiSupportRepository(this._apiClient);

  /// Go API 客户端。
  final ApiClient _apiClient;

  /// 调用客服工单接口提交反馈。
  @override
  Future<void> submitTicket({required String message}) {
    return _apiClient.postData<void>(
      ApiEndpoints.supportTickets,
      body: {'message': message},
      parseData: (_) {},
    );
  }
}
