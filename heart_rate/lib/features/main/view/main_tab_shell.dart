import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../features/paywall/model/paywall_entry_state.dart';
import '../../../features/paywall/viewmodel/paywall_view_model.dart';
import '../../../features/profile/model/subscription_state.dart';
import '../../../features/profile/viewmodel/profile_view_model.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../measurement/view/measurement_home_page.dart';
import '../../profile/view/profile_page.dart';
import '../../reports/view/report_history_page.dart';

/// 底部三 Tab 主框架：测量、记录、我的。
class MainTabShell extends StatefulWidget {
  const MainTabShell({super.key});

  @override
  State<MainTabShell> createState() => _MainTabShellState();
}

class _MainTabShellState extends State<MainTabShell> {
  /// 当前选中的底部 Tab 索引，使用 IndexedStack 保留各 Tab 页面状态。
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _loadInitialEntitlement();
      _showAutomaticPaywallIfNeeded();
    });
  }

  /// 启动后加载用户权益；当前为 mock，Go API 接入后仍复用该入口。
  Future<void> _loadInitialEntitlement() async {
    if (!mounted) {
      return;
    }
    final profileViewModel = context.read<ProfileViewModel>();
    if (profileViewModel.hasLoadedEntitlement) {
      return;
    }
    await profileViewModel.loadEntitlement();
    if (!mounted) {
      return;
    }
  }

  /// 冷启动后为非 Pro 用户自动展示一次支付页，避免同一启动周期重复打扰。
  void _showAutomaticPaywallIfNeeded() {
    if (!mounted) {
      return;
    }

    final paywallViewModel = context.read<PaywallViewModel>();
    final entitlement = context.read<ProfileViewModel>().entitlement;
    final shouldShowPaywall =
        entitlement.subscriptionState != SubscriptionState.active &&
        !paywallViewModel.hasShownAutomaticPaywall;

    if (!shouldShowPaywall) {
      return;
    }

    paywallViewModel.markAutomaticPaywallShown();
    context.push('/paywall', extra: PaywallEntryState.notPro);
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final pages = <Widget>[
      const MeasurementHomePage(),
      const ReportHistoryPage(),
      const ProfilePage(),
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        backgroundColor: Colors.white,
        indicatorColor: AppColors.primarySoft,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.favorite_border_rounded),
            selectedIcon: const Icon(Icons.favorite_rounded),
            label: localizations.tabMeasure,
          ),
          NavigationDestination(
            icon: const Icon(Icons.assignment_outlined),
            selectedIcon: const Icon(Icons.assignment_rounded),
            label: localizations.tabHistory,
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline_rounded),
            selectedIcon: const Icon(Icons.person_rounded),
            label: localizations.tabMe,
          ),
        ],
      ),
    );
  }
}
