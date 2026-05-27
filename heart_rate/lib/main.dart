import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'app/app.dart';
import 'core/localization/app_language_controller.dart';
import 'core/network/api_client.dart';
import 'core/network/api_config.dart';
import 'core/network/request_header_interceptor.dart';
import 'core/session/anonymous_session_service.dart';
import 'core/session/app_session_controller.dart';
import 'core/storage/local_storage_service.dart';
import 'features/measurement/viewmodel/measurement_flow_view_model.dart';
import 'features/paywall/viewmodel/paywall_view_model.dart';
import 'features/profile/viewmodel/profile_view_model.dart';
import 'features/reports/viewmodel/report_history_view_model.dart';

/// App 启动入口。负责初始化本地语言、匿名会话、API 客户端和全局 ViewModel。
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final storageService = LocalStorageService();
  final languageController = AppLanguageController(storageService);
  await languageController.loadInitialLocale();

  final sessionController = AppSessionController(
    AnonymousSessionService(storageService),
  );
  await sessionController.initialize();

  final packageInfo = await PackageInfo.fromPlatform();
  final apiClient = ApiClient(
    config: const ApiConfig(),
    interceptors: [
      RequestHeaderInterceptor(
        sessionController: sessionController,
        languageController: languageController,
        packageInfo: packageInfo,
      ),
    ],
  );

  runApp(
    HeartStressApp(
      apiClient: apiClient,
      sessionController: sessionController,
      languageController: languageController,
      measurementFlowViewModel: MeasurementFlowViewModel(),
      paywallViewModel: PaywallViewModel(),
      profileViewModel: ProfileViewModel(),
      reportHistoryViewModel: ReportHistoryViewModel(),
    ),
  );
}
