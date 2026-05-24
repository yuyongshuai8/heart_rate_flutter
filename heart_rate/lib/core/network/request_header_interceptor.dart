import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../localization/app_language_controller.dart';
import '../session/app_session_controller.dart';

/// 请求头拦截器。为所有 Go API 请求自动附带匿名账号、语言、平台和版本信息。
class RequestHeaderInterceptor extends Interceptor {
  RequestHeaderInterceptor({
    required AppSessionController sessionController,
    required AppLanguageController languageController,
    required PackageInfo packageInfo,
  }) : _sessionController = sessionController,
       _languageController = languageController,
       _packageInfo = packageInfo;

  /// 提供当前匿名账号 ID。
  final AppSessionController _sessionController;

  /// 提供当前界面语言，用于服务端返回匹配语言的文案或错误码映射。
  final AppLanguageController _languageController;

  /// 提供版本号和构建号，便于服务端日志定位客户端版本。
  final PackageInfo _packageInfo;

  /// 在请求发出前注入所有公共 header。
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final anonymousId = _sessionController.anonymousId;
    if (anonymousId != null && anonymousId.isNotEmpty) {
      options.headers['X-Anonymous-Id'] = anonymousId;
    }

    options.headers['Accept-Language'] = _languageController.languageCode;
    options.headers['X-Platform'] = defaultTargetPlatform.name;
    options.headers['X-App-Version'] = _packageInfo.version;
    options.headers['X-App-Build'] = _packageInfo.buildNumber;
    handler.next(options);
  }
}
