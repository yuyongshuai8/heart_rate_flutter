import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heart_rate/core/localization/app_language_controller.dart';
import 'package:heart_rate/core/network/request_header_interceptor.dart';
import 'package:heart_rate/core/session/anonymous_session_service.dart';
import 'package:heart_rate/core/session/app_session_controller.dart';
import 'package:heart_rate/core/storage/local_storage_service.dart';
import 'package:heart_rate/features/profile/model/subscription_state.dart';
import 'package:heart_rate/features/profile/model/user_entitlement.dart';
import 'package:package_info_plus/package_info_plus.dart';

class _MemoryStorageService extends LocalStorageService {
  String? languageCode;
  String? anonymousUserId;

  @override
  Future<String?> readLanguageCode() async => languageCode;

  @override
  Future<void> saveLanguageCode(String code) async {
    languageCode = code;
  }

  @override
  Future<String?> readAnonymousUserId() async => anonymousUserId;

  @override
  Future<void> saveAnonymousUserId(String userId) async {
    anonymousUserId = userId;
  }

  @override
  Future<void> deleteAnonymousUserId() async {
    anonymousUserId = null;
  }
}

void main() {
  test(
    'anonymous session is generated and persisted on first launch',
    () async {
      final storage = _MemoryStorageService();
      final service = AnonymousSessionService(storage);

      final session = await service.loadOrCreateSession();

      expect(session.anonymousId, startsWith('anon_'));
      expect(storage.anonymousUserId, session.anonymousId);
    },
  );

  test('anonymous session reuses stored id', () async {
    final storage = _MemoryStorageService()..anonymousUserId = 'anon_existing';
    final service = AnonymousSessionService(storage);

    final session = await service.loadOrCreateSession();

    expect(session.anonymousId, 'anon_existing');
  });

  test('entitlement json maps server fields into app model', () {
    final entitlement = UserEntitlement.fromJson({
      'subscriptionStatus': 'active',
      'remainingFreeReports': 0,
      'usedFreeReports': 3,
      'proExpiresAt': '2026-06-24T00:00:00Z',
    });

    expect(entitlement.subscriptionState, SubscriptionState.active);
    expect(entitlement.isPro, isTrue);
    expect(entitlement.canUseDeepMeasurement, isTrue);
    expect(entitlement.usedFreeReports, 3);
  });

  test('request interceptor attaches session and language headers', () async {
    final storage = _MemoryStorageService()
      ..anonymousUserId = 'anon_header'
      ..languageCode = 'zh';
    final languageController = AppLanguageController(storage);
    await languageController.loadInitialLocale();
    final sessionController = AppSessionController(
      AnonymousSessionService(storage),
    );
    await sessionController.initialize();

    final interceptor = RequestHeaderInterceptor(
      sessionController: sessionController,
      languageController: languageController,
      packageInfo: PackageInfo(
        appName: 'Heart Stress',
        packageName: 'com.example.heartRate',
        version: '1.0.0',
        buildNumber: '1',
      ),
    );
    final options = RequestOptions(path: '/v1/reports');

    interceptor.onRequest(options, RequestInterceptorHandler());

    expect(options.headers['X-Anonymous-Id'], 'anon_header');
    expect(options.headers['Accept-Language'], 'zh');
    expect(options.headers['X-App-Version'], '1.0.0');
    expect(options.headers['X-App-Build'], '1');
  });
}
