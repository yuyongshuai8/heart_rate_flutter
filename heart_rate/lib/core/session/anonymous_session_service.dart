import 'dart:math';

import '../storage/local_storage_service.dart';
import 'anonymous_session.dart';

/// 匿名会话服务。负责生成、读取和保存匿名账号，后续可在这里接入 Go 会话同步接口。
class AnonymousSessionService {
  AnonymousSessionService(this._storageService, {Random? random})
    : _random = random ?? Random.secure();

  /// 负责读写 secure storage 中的匿名账号 ID。
  final LocalStorageService _storageService;

  /// 安全随机数生成器，用于生成难以预测的本地匿名 ID。
  final Random _random;

  /// 获取当前匿名会话；首次启动没有本地 ID 时创建并持久化。
  Future<AnonymousSession> loadOrCreateSession() async {
    final storedId = await _storageService.readAnonymousUserId();
    if (storedId != null && storedId.isNotEmpty) {
      return AnonymousSession(anonymousId: storedId);
    }

    final anonymousId = _createAnonymousId();
    await _storageService.saveAnonymousUserId(anonymousId);
    return AnonymousSession(anonymousId: anonymousId);
  }

  /// 仅在极端调试或用户明确重置本地会话时使用；删除所有数据不应默认清理该 ID。
  Future<void> clearLocalSession() {
    return _storageService.deleteAnonymousUserId();
  }

  /// 创建本地匿名 ID。前缀便于日志识别来源，随机段降低碰撞概率。
  String _createAnonymousId() {
    final timestamp = DateTime.now().microsecondsSinceEpoch.toRadixString(16);
    final randomPart = List<int>.generate(
      16,
      (_) => _random.nextInt(256),
    ).map((byte) => byte.toRadixString(16).padLeft(2, '0')).join();
    return 'anon_$timestamp$randomPart';
  }
}
