import 'package:flutter/foundation.dart';

import 'anonymous_session.dart';
import 'anonymous_session_repository.dart';
import 'anonymous_session_service.dart';

/// App 会话控制器。集中暴露当前匿名账号，避免各业务模块各自读取本地存储。
class AppSessionController extends ChangeNotifier {
  AppSessionController(
    this._sessionService, {
    AnonymousSessionRepository? repository,
  }) : _repository = repository ?? MockAnonymousSessionRepository();

  /// 本地匿名会话读写服务。
  final AnonymousSessionService _sessionService;

  /// 匿名会话同步仓库；当前默认 mock，Go API 接入后可切换真实实现。
  final AnonymousSessionRepository _repository;

  /// 当前 App 运行期持有的匿名会话。
  AnonymousSession? _session;

  /// 当前匿名会话完整对象。
  AnonymousSession? get session => _session;

  /// 当前匿名账号 ID，网络层会通过该值写入请求头。
  String? get anonymousId => _session?.anonymousId;

  /// 是否已经完成匿名会话初始化。
  bool get hasSession => _session != null;

  /// App 启动阶段初始化匿名会话，后续可扩展为同步服务端会话。
  Future<void> initialize() async {
    final localSession = await _sessionService.loadOrCreateSession();
    _session = await _repository.syncSession(localSession);
    notifyListeners();
  }
}
