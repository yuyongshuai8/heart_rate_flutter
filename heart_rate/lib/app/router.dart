import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/main/view/main_tab_shell.dart';
import '../features/measurement/model/measurement_mode.dart';
import '../features/measurement/view/analyzing_page.dart';
import '../features/measurement/view/camera_measurement_page.dart';
import '../features/measurement/view/measurement_prepare_page.dart';
import '../features/paywall/model/paywall_entry_state.dart';
import '../features/paywall/view/paywall_page.dart';
import '../features/profile/view/about_page.dart';
import '../features/profile/view/contact_support_page.dart';
import '../features/profile/view/language_page.dart';
import '../features/profile/view/legal_web_page.dart';
import '../features/reports/view/report_detail_page.dart';

/// 创建应用路由。页面跳转采用 iOS 风格 push，支付页作为模态覆盖。
GoRouter createAppRouter() {
  return GoRouter(
    initialLocation: '/',
    routes: [
      /// 三 Tab 根页面。
      GoRoute(path: '/', builder: (context, state) => const MainTabShell()),

      /// 测量前准备页，承载手指放置和扣次规则提示。
      GoRoute(
        path: '/measurement/prepare',
        builder: (context, state) {
          return MeasurementPreparePage(mode: _measurementModeFromExtra(state));
        },
      ),

      /// 相机采集页，后续接入真实 PPG image stream。
      GoRoute(
        path: '/measurement/camera',
        builder: (context, state) {
          return CameraMeasurementPage(mode: _measurementModeFromExtra(state));
        },
      ),

      /// 测量完成后的短暂分析页，结束后进入报告详情。
      GoRoute(
        path: '/measurement/analyzing',
        builder: (context, state) {
          return AnalyzingPage(mode: _measurementModeFromExtra(state));
        },
      ),

      /// 报告详情页，通过路径参数定位具体报告。
      GoRoute(
        path: '/reports/:id',
        builder: (context, state) {
          return ReportDetailPage(reportId: state.pathParameters['id']!);
        },
      ),

      /// 专业版支付页，使用自定义转场模拟模态弹出。
      GoRoute(
        path: '/paywall',
        pageBuilder: (context, state) {
          final entryState = state.extra is PaywallEntryState
              ? state.extra! as PaywallEntryState
              : PaywallEntryState.notPro;
          return CustomTransitionPage<void>(
            fullscreenDialog: true,
            transitionDuration: const Duration(milliseconds: 280),
            reverseTransitionDuration: const Duration(milliseconds: 220),
            child: PaywallPage(entryState: entryState),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
                  final offsetAnimation =
                      Tween<Offset>(
                        begin: const Offset(0, 1),
                        end: Offset.zero,
                      ).animate(
                        CurvedAnimation(
                          parent: animation,
                          curve: Curves.easeOutCubic,
                        ),
                      );
                  return SlideTransition(
                    position: offsetAnimation,
                    child: child,
                  );
                },
          );
        },
      ),
      GoRoute(
        path: '/language',
        builder: (context, state) => const LanguagePage(),
      ),

      /// 客服反馈页，后续提交到 Go API。
      GoRoute(
        path: '/support',
        builder: (context, state) => const ContactSupportPage(),
      ),

      /// 法律文档 H5 页，type 区分隐私政策和服务条款。
      GoRoute(
        path: '/legal/:type',
        builder: (context, state) {
          return LegalWebPage(type: state.pathParameters['type'] ?? 'privacy');
        },
      ),

      /// 关于页，展示 App 图标、名称和版本号。
      GoRoute(path: '/about', builder: (context, state) => const AboutPage()),
    ],
  );
}

/// 从路由 extra 读取测量模式，缺省时回退到日常测量。
MeasurementMode _measurementModeFromExtra(GoRouterState state) {
  return state.extra is MeasurementMode
      ? state.extra! as MeasurementMode
      : MeasurementMode.daily;
}
