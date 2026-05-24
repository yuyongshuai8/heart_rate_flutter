/// 匿名会话模型。服务端正式接入后，匿名 ID 会作为用户权益和报告归属的主键。
class AnonymousSession {
  const AnonymousSession({required this.anonymousId});

  /// 当前设备持有的匿名账号 ID，存储在 secure storage / Keychain 中。
  final String anonymousId;
}
