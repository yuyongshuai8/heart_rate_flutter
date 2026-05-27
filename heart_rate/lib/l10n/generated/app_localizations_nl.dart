// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appName => 'Heart Stress';

  @override
  String get tabMeasure => 'Measure';

  @override
  String get tabHistory => 'History';

  @override
  String get tabMe => 'Me';

  @override
  String get today => 'Today';

  @override
  String get readyToMeasure => 'Ready to measure';

  @override
  String get lastStatusYesterday => 'Last status · Yesterday 22:18';

  @override
  String get stressLoadElevated => 'Stress load elevated';

  @override
  String get stressBalanced => 'Stress is in balance';

  @override
  String get stressLow => 'Low stress level';

  @override
  String get stressScore => 'Stress score';

  @override
  String get calm => 'Calm';

  @override
  String get balanced => 'Balanced';

  @override
  String get elevated => 'Elevated';

  @override
  String get averageBpm => 'Average BPM';

  @override
  String get recoveryScore => 'Recovery';

  @override
  String get confidence => 'Confidence';

  @override
  String get dailyMeasurement => 'Daily';

  @override
  String get dailyMeasurementDescription =>
      'About 75 seconds, quick state check';

  @override
  String get deepMeasurement => 'Deep';

  @override
  String get deepMeasurementDescription => 'About 180 seconds, full report';

  @override
  String get locked => 'Locked';

  @override
  String get startDailyMeasurement => 'Start daily measurement';

  @override
  String get startDeepMeasurement => 'Start deep measurement';

  @override
  String get anonymousUser => 'Anonymous user';

  @override
  String freeReportsLeft(int count) {
    return '$count free reports left';
  }

  @override
  String get proActive => 'Pro active';

  @override
  String get proYearlyActive => 'Yearly plan active';

  @override
  String get measurementPreparation => 'Prepare';

  @override
  String get dailyMeasurementDuration => 'Daily · about 75 seconds';

  @override
  String get keepStill => 'Sit calmly';

  @override
  String get measurementTip =>
      'Gently cover the rear camera and flash. Avoid pressing too hard.';

  @override
  String get openCameraAndStart => 'Open camera and start';

  @override
  String get searchingSignal => 'Searching signal';

  @override
  String get coverCamera => 'Cover the camera';

  @override
  String get coverCameraHint =>
      'Cover both rear camera and flash with your finger.';

  @override
  String get fingerCoverage => 'Finger coverage';

  @override
  String get notDetected => 'Not detected';

  @override
  String get capturing => 'Capturing';

  @override
  String get stableSignal => 'Signal stable. Keep still.';

  @override
  String get realTimeBpm => 'Real-time BPM';

  @override
  String get captureProgress => 'Progress';

  @override
  String get signalStrength => 'Signal strength';

  @override
  String get good => 'Good';

  @override
  String get validRri => 'Valid RRI';

  @override
  String get adjustPosition => 'Adjust position';

  @override
  String get positionNotAccurate => 'Position is not accurate';

  @override
  String get positionHint => 'Fully cover the center of the camera.';

  @override
  String get weakSignal => 'Signal is weak. Waiting for stability.';

  @override
  String get stableFrames => 'Stable frames';

  @override
  String get measurementPaused => 'Paused';

  @override
  String get signalInterrupted => 'Signal interrupted';

  @override
  String get pauseCountdown => 'Pause countdown';

  @override
  String get generatingReport => 'Generating report';

  @override
  String get generatingReportDescription =>
      'Analyzing rhythm intervals, signal quality, and stress reference metrics.';

  @override
  String get recordsTitle => 'Records';

  @override
  String get all => 'All';

  @override
  String get daily => 'Daily';

  @override
  String get deep => 'Deep';

  @override
  String get viewDetail => 'View detail';

  @override
  String get noDailyRecords => 'No daily records yet';

  @override
  String get noDailyRecordsDescription =>
      'Daily reports will appear here after a successful measurement.';

  @override
  String get reportDetail => 'Report detail';

  @override
  String get overallSummary => 'Summary';

  @override
  String get dailySummaryText =>
      'Your stress load is in the balanced range with stable rhythm. Use this as a reference for your current body rhythm.';

  @override
  String get deepSummaryText =>
      'Your stress load is elevated. Heart rate and short-term variability suggest more room for recovery.';

  @override
  String get coreMetrics => 'Core metrics';

  @override
  String get detailEvaluation => 'Detailed evaluation';

  @override
  String get averageHeartRateEvaluation =>
      'Heart rate stayed in a moderate range during measurement.';

  @override
  String get recoveryEvaluation =>
      'Recovery is relatively good. Keep regular rest and light activity.';

  @override
  String get balanceEvaluation =>
      'Balance is in a good range between stress load and recovery.';

  @override
  String get signalQuality => 'Signal quality';

  @override
  String get signalQualityEvaluation =>
      'Finger coverage and waveform stability were good.';

  @override
  String get lifestyleAdvice => 'Lifestyle suggestions';

  @override
  String get adviceKeepRhythm => 'Keep your current rhythm';

  @override
  String get adviceKeepRhythmDetail =>
      'Maintain regular rest and light activity.';

  @override
  String get adviceObserveTrend => 'Observe the trend';

  @override
  String get adviceObserveTrendDetail =>
      'A single report reflects the current state. Continuous records are more useful.';

  @override
  String get deepMetrics => 'Deep metrics';

  @override
  String get rriTrend => 'RRI rhythm trend';

  @override
  String get stressLoadTrend => 'Stress load trend';

  @override
  String get averageRri => 'Average RRI';

  @override
  String get rmssd => 'RMSSD';

  @override
  String get rhythmStability => 'Rhythm stability';

  @override
  String get parasympatheticActivity => 'Parasympathetic activity';

  @override
  String get sympatheticLoad => 'Sympathetic load';

  @override
  String get getPro => 'Get Pro';

  @override
  String proExpiresAt(String date) {
    return 'Pro expires on $date';
  }

  @override
  String get restorePro => 'Restore Pro';

  @override
  String entitlementFreeReports(int count) {
    return 'Entitlement: $count free reports left';
  }

  @override
  String get entitlementUnlimited => 'Entitlement: unlimited reports';

  @override
  String get switchLanguage => 'Change interface language';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get contactSupport => 'Contact Support';

  @override
  String get deleteAllData => 'Delete all data';

  @override
  String get shareApp => 'Share app';

  @override
  String get about => 'About';

  @override
  String get questionOrSuggestion => 'Question or suggestion';

  @override
  String get supportPlaceholder =>
      'Describe your issue or tell us what you want to improve.';

  @override
  String get supportHelper =>
      'App version, platform, and anonymous account ID will be attached.';

  @override
  String get submit => 'Submit';

  @override
  String get deleteAllDataQuestion => 'Delete all data?';

  @override
  String get deleteAllDataDescription =>
      'Measurement records, report history, anonymous account data, and server-side entitlement records will be deleted. Your App Store / Google Play subscription is still managed by the platform. Cancel renewal in system subscription settings if needed.';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirmDelete => 'Delete';

  @override
  String versionFormat(String version, String build) {
    return 'Version $version ($build)';
  }

  @override
  String get unlockPro => 'Unlock Pro';

  @override
  String get unlockProDescription =>
      'Use deep measurement, full reports, and detailed rhythm analysis. Subscription is linked to the current Apple ID / Google account.';

  @override
  String get pro => 'PRO';

  @override
  String get free => 'Free';

  @override
  String get fullReport => 'Full report';

  @override
  String get deepMetricEvaluation => 'Deep metric evaluation';

  @override
  String get reportHistorySaved => 'Report history';

  @override
  String get restorePurchase => 'Restore purchase';

  @override
  String get basic => 'Basic';

  @override
  String get monthlyPlan => 'Monthly';

  @override
  String get yearlyPlan => 'Yearly';

  @override
  String get monthlyPlanDescription => 'Flexible subscription, cancel anytime';

  @override
  String get yearlyPlanDescription => 'Best for long-term trend tracking';

  @override
  String get betterValue => 'Best value';

  @override
  String get continueText => 'Continue';

  @override
  String get autoRenewHint => 'Auto-renewable. Cancel anytime.';

  @override
  String get proActivated => 'Pro activated';

  @override
  String get continueUsing => 'Continue';

  @override
  String get currentPlan => 'Current plan';

  @override
  String get expiresAt => 'Expires';

  @override
  String get entitlementStatus => 'Entitlement';

  @override
  String get restoreProDescription =>
      'If you purchased with the current Apple ID / Google account, you can restore Pro.';

  @override
  String get reSubscribe => 'Subscribe again';

  @override
  String get month => 'month';

  @override
  String get year => 'year';

  @override
  String get minimumDuration120s => 'Minimaal 120 s';

  @override
  String get proOnly => 'Alleen Pro';

  @override
  String get minimumDuration45s => '45s min';

  @override
  String get deductSuccessOnly => 'Success only';

  @override
  String get averageRriEvaluation =>
      'Average rhythm interval for this measurement.';

  @override
  String get rmssdEvaluation => 'Short-term variability is moderate to low.';

  @override
  String get rhythmStabilityEvaluation =>
      'Rhythm is usable but still has some variation.';

  @override
  String get parasympatheticEvaluation =>
      'Recovery activity is in the middle range.';

  @override
  String get sympatheticLoadEvaluation =>
      'Load is elevated. Consider recovery time.';

  @override
  String get legalPlaceholder =>
      'This is a placeholder page. Formal content will be prepared before release.';
}
