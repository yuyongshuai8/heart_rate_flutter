import 'package:flutter/foundation.dart';

import '../repository/paywall_repository.dart';

/// 支付页 ViewModel。真实支付接入后会读取 StoreKit / Google Play 商品和订阅状态。
class PaywallViewModel extends ChangeNotifier {
  PaywallViewModel({PaywallRepository? repository})
    : _repository = repository ?? MockPaywallRepository();

  /// 支付仓库，真实支付接入后负责提交和恢复平台交易。
  final PaywallRepository _repository;

  /// 当前冷启动周期是否已经自动展示过支付页。
  bool _hasShownAutomaticPaywall = false;

  /// 当前选中的订阅方案标识，默认月卡。
  String _selectedPlan = 'monthly';

  /// 是否已经自动展示过支付页。
  bool get hasShownAutomaticPaywall => _hasShownAutomaticPaywall;

  /// 当前选中的订阅方案标识。
  String get selectedPlan => _selectedPlan;

  /// 标记本次启动已自动弹过支付页，避免重复打扰用户。
  void markAutomaticPaywallShown() {
    _hasShownAutomaticPaywall = true;
  }

  /// 切换订阅方案选中状态。
  void selectPlan(String plan) {
    _selectedPlan = plan;
    notifyListeners();
  }

  /// 预留恢复购买流程，真实支付 SDK 接入后由 UI 调用。
  Future<void> restorePurchase({required String platform}) async {
    await _repository.restorePurchase(platform: platform);
  }
}
