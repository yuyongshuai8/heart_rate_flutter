import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_supported_languages.dart';
import '../core/localization/app_language_controller.dart';
import '../core/network/api_client.dart';
import '../core/session/app_session_controller.dart';
import '../features/measurement/viewmodel/measurement_flow_view_model.dart';
import '../features/paywall/viewmodel/paywall_view_model.dart';
import '../features/profile/viewmodel/profile_view_model.dart';
import '../features/reports/viewmodel/report_history_view_model.dart';
import '../l10n/generated/app_localizations.dart';
import 'router.dart';
import 'theme.dart';

/// 应用根组件，集中注入全局 ViewModel、路由和本地化配置。
class HeartStressApp extends StatelessWidget {
  HeartStressApp({
    super.key,
    required ApiClient apiClient,
    required AppSessionController sessionController,
    required AppLanguageController languageController,
    required MeasurementFlowViewModel measurementFlowViewModel,
    required PaywallViewModel paywallViewModel,
    required ProfileViewModel profileViewModel,
    required ReportHistoryViewModel reportHistoryViewModel,
  }) : _apiClient = apiClient,
       _sessionController = sessionController,
       _languageController = languageController,
       _measurementFlowViewModel = measurementFlowViewModel,
       _paywallViewModel = paywallViewModel,
       _profileViewModel = profileViewModel,
       _reportHistoryViewModel = reportHistoryViewModel,
       _router = createAppRouter();

  /// 全局 API 客户端，供各业务仓库按需获取。
  final ApiClient _apiClient;

  /// 全局匿名会话控制器，提供当前匿名账号。
  final AppSessionController _sessionController;

  /// 全局语言控制器，驱动 MaterialApp locale。
  final AppLanguageController _languageController;

  /// 测量流程控制器，驱动准备、采集、分析和报告生成。
  final MeasurementFlowViewModel _measurementFlowViewModel;

  /// 支付页状态控制器。
  final PaywallViewModel _paywallViewModel;

  /// 我的页和权益状态控制器。
  final ProfileViewModel _profileViewModel;

  /// 报告列表和详情状态控制器。
  final ReportHistoryViewModel _reportHistoryViewModel;

  /// App 路由配置。
  final RouterConfig<Object> _router;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider.value(value: _apiClient),
        ChangeNotifierProvider.value(value: _sessionController),
        ChangeNotifierProvider.value(value: _languageController),
        ChangeNotifierProvider.value(value: _measurementFlowViewModel),
        ChangeNotifierProvider.value(value: _paywallViewModel),
        ChangeNotifierProvider.value(value: _profileViewModel),
        ChangeNotifierProvider.value(value: _reportHistoryViewModel),
      ],
      child: Consumer<AppLanguageController>(
        builder: (context, languageController, child) {
          return MaterialApp.router(
            title: 'Heart Stress',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            routerConfig: _router,
            locale: languageController.locale,
            supportedLocales: AppSupportedLanguages.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
          );
        },
      ),
    );
  }
}
