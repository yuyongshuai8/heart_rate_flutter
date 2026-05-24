import '../network/api_client.dart';
import '../network/api_endpoints.dart';
import 'anonymous_session.dart';

/// 匿名会话仓库。服务端接入后用于注册或同步当前匿名账号。
abstract class AnonymousSessionRepository {
  /// 将本地匿名会话同步到服务端，并返回服务端确认后的会话。
  Future<AnonymousSession> syncSession(AnonymousSession localSession);
}

/// 当前阶段不访问网络，直接复用本地匿名会话。
class MockAnonymousSessionRepository implements AnonymousSessionRepository {
  @override
  Future<AnonymousSession> syncSession(AnonymousSession localSession) async {
    return localSession;
  }
}

/// Go API 匿名会话仓库。服务端可返回合并后的匿名账号 ID。
class ApiAnonymousSessionRepository implements AnonymousSessionRepository {
  ApiAnonymousSessionRepository(this._apiClient);

  /// Go API 客户端，用于提交匿名账号同步请求。
  final ApiClient _apiClient;

  /// 调用 Go API 同步匿名账号，服务端可返回合并或修正后的 anonymousId。
  @override
  Future<AnonymousSession> syncSession(AnonymousSession localSession) {
    return _apiClient.postData<AnonymousSession>(
      ApiEndpoints.anonymousSession,
      body: {'anonymousId': localSession.anonymousId},
      parseData: (json) {
        final map = json as Map<String, dynamic>;
        return AnonymousSession(anonymousId: map['anonymousId'] as String);
      },
    );
  }
}
