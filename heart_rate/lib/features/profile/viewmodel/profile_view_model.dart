import 'package:flutter/foundation.dart';

import '../model/subscription_state.dart';
import '../model/user_entitlement.dart';
import '../repository/profile_repository.dart';

/// 我的页 ViewModel，维护匿名用户权益、删除数据和支付入口状态。
class ProfileViewModel extends ChangeNotifier {
  ProfileViewModel({ProfileRepository? repository})
    : _repository = repository ?? MockProfileRepository();

  /// 权益仓库，当前默认 mock，Go API 接入后可替换真实实现。
  final ProfileRepository _repository;

  /// 当前匿名账号权益，驱动首页测量入口和我的页文案。
  UserEntitlement _entitlement = const UserEntitlement(
    subscriptionState: SubscriptionState.neverPurchased,
    remainingFreeReports: 3,
  );

  /// 是否已经完成首次权益加载。
  bool _hasLoadedEntitlement = false;

  /// 当前匿名账号权益。
  UserEntitlement get entitlement => _entitlement;

  /// 是否已经加载过权益，避免启动阶段重复请求。
  bool get hasLoadedEntitlement => _hasLoadedEntitlement;

  /// 首次进入 App 时加载权益。当前默认 mock，后续切换为 Go API。
  Future<void> loadEntitlement() async {
    _entitlement = await _repository.fetchEntitlement();
    _hasLoadedEntitlement = true;
    notifyListeners();
  }

  /// 调试用：模拟 Pro 有效状态，后续接入真实支付后删除或迁移到调试菜单。
  void simulateProActive() {
    _entitlement = UserEntitlement(
      subscriptionState: SubscriptionState.active,
      remainingFreeReports: 3,
      proExpiresAt: DateTime(2026, 6, 24),
    );
    notifyListeners();
  }

  /// 调试用：模拟 Pro 过期状态，后续接入真实支付后删除或迁移到调试菜单。
  void simulateExpired() {
    _entitlement = const UserEntitlement(
      subscriptionState: SubscriptionState.expired,
      remainingFreeReports: 1,
    );
    notifyListeners();
  }

  /// 删除服务端用户数据后的本地刷新策略。Keychain 免费权益标记后续不清理。
  Future<void> resetAfterDeletingData() async {
    await _repository.deleteAllData();
    _entitlement = const UserEntitlement(
      subscriptionState: SubscriptionState.neverPurchased,
      remainingFreeReports: 0,
    );
    notifyListeners();
  }
}
