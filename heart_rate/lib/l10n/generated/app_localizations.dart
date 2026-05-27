import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_no.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('da'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fi'),
    Locale('fr'),
    Locale('it'),
    Locale('nl'),
    Locale('no'),
    Locale('pl'),
    Locale('pt'),
    Locale('sv'),
    Locale('zh'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Heart Stress'**
  String get appName;

  /// No description provided for @tabMeasure.
  ///
  /// In en, this message translates to:
  /// **'Measure'**
  String get tabMeasure;

  /// No description provided for @tabHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get tabHistory;

  /// No description provided for @tabMe.
  ///
  /// In en, this message translates to:
  /// **'Me'**
  String get tabMe;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @readyToMeasure.
  ///
  /// In en, this message translates to:
  /// **'Ready to measure'**
  String get readyToMeasure;

  /// No description provided for @lastStatusYesterday.
  ///
  /// In en, this message translates to:
  /// **'Last status · Yesterday 22:18'**
  String get lastStatusYesterday;

  /// No description provided for @stressLoadElevated.
  ///
  /// In en, this message translates to:
  /// **'Stress load elevated'**
  String get stressLoadElevated;

  /// No description provided for @stressBalanced.
  ///
  /// In en, this message translates to:
  /// **'Stress is in balance'**
  String get stressBalanced;

  /// No description provided for @stressLow.
  ///
  /// In en, this message translates to:
  /// **'Low stress level'**
  String get stressLow;

  /// No description provided for @stressScore.
  ///
  /// In en, this message translates to:
  /// **'Stress score'**
  String get stressScore;

  /// No description provided for @calm.
  ///
  /// In en, this message translates to:
  /// **'Calm'**
  String get calm;

  /// No description provided for @balanced.
  ///
  /// In en, this message translates to:
  /// **'Balanced'**
  String get balanced;

  /// No description provided for @elevated.
  ///
  /// In en, this message translates to:
  /// **'Elevated'**
  String get elevated;

  /// No description provided for @averageBpm.
  ///
  /// In en, this message translates to:
  /// **'Average BPM'**
  String get averageBpm;

  /// No description provided for @recoveryScore.
  ///
  /// In en, this message translates to:
  /// **'Recovery'**
  String get recoveryScore;

  /// No description provided for @confidence.
  ///
  /// In en, this message translates to:
  /// **'Confidence'**
  String get confidence;

  /// No description provided for @dailyMeasurement.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get dailyMeasurement;

  /// No description provided for @dailyMeasurementDescription.
  ///
  /// In en, this message translates to:
  /// **'About 75 seconds, quick state check'**
  String get dailyMeasurementDescription;

  /// No description provided for @deepMeasurement.
  ///
  /// In en, this message translates to:
  /// **'Deep'**
  String get deepMeasurement;

  /// No description provided for @deepMeasurementDescription.
  ///
  /// In en, this message translates to:
  /// **'About 180 seconds, full report'**
  String get deepMeasurementDescription;

  /// No description provided for @locked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get locked;

  /// No description provided for @startDailyMeasurement.
  ///
  /// In en, this message translates to:
  /// **'Start daily measurement'**
  String get startDailyMeasurement;

  /// No description provided for @startDeepMeasurement.
  ///
  /// In en, this message translates to:
  /// **'Start deep measurement'**
  String get startDeepMeasurement;

  /// No description provided for @anonymousUser.
  ///
  /// In en, this message translates to:
  /// **'Anonymous user'**
  String get anonymousUser;

  /// No description provided for @freeReportsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count} free reports left'**
  String freeReportsLeft(int count);

  /// No description provided for @proActive.
  ///
  /// In en, this message translates to:
  /// **'Pro active'**
  String get proActive;

  /// No description provided for @proYearlyActive.
  ///
  /// In en, this message translates to:
  /// **'Yearly plan active'**
  String get proYearlyActive;

  /// No description provided for @measurementPreparation.
  ///
  /// In en, this message translates to:
  /// **'Prepare'**
  String get measurementPreparation;

  /// No description provided for @dailyMeasurementDuration.
  ///
  /// In en, this message translates to:
  /// **'Daily · about 75 seconds'**
  String get dailyMeasurementDuration;

  /// No description provided for @keepStill.
  ///
  /// In en, this message translates to:
  /// **'Sit calmly'**
  String get keepStill;

  /// No description provided for @measurementTip.
  ///
  /// In en, this message translates to:
  /// **'Gently cover the rear camera and flash. Avoid pressing too hard.'**
  String get measurementTip;

  /// No description provided for @openCameraAndStart.
  ///
  /// In en, this message translates to:
  /// **'Open camera and start'**
  String get openCameraAndStart;

  /// No description provided for @searchingSignal.
  ///
  /// In en, this message translates to:
  /// **'Searching signal'**
  String get searchingSignal;

  /// No description provided for @coverCamera.
  ///
  /// In en, this message translates to:
  /// **'Cover the camera'**
  String get coverCamera;

  /// No description provided for @coverCameraHint.
  ///
  /// In en, this message translates to:
  /// **'Cover both rear camera and flash with your finger.'**
  String get coverCameraHint;

  /// No description provided for @fingerCoverage.
  ///
  /// In en, this message translates to:
  /// **'Finger coverage'**
  String get fingerCoverage;

  /// No description provided for @notDetected.
  ///
  /// In en, this message translates to:
  /// **'Not detected'**
  String get notDetected;

  /// No description provided for @capturing.
  ///
  /// In en, this message translates to:
  /// **'Capturing'**
  String get capturing;

  /// No description provided for @stableSignal.
  ///
  /// In en, this message translates to:
  /// **'Signal stable. Keep still.'**
  String get stableSignal;

  /// No description provided for @realTimeBpm.
  ///
  /// In en, this message translates to:
  /// **'Real-time BPM'**
  String get realTimeBpm;

  /// No description provided for @captureProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get captureProgress;

  /// No description provided for @signalStrength.
  ///
  /// In en, this message translates to:
  /// **'Signal strength'**
  String get signalStrength;

  /// No description provided for @good.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get good;

  /// No description provided for @validRri.
  ///
  /// In en, this message translates to:
  /// **'Valid RRI'**
  String get validRri;

  /// No description provided for @adjustPosition.
  ///
  /// In en, this message translates to:
  /// **'Adjust position'**
  String get adjustPosition;

  /// No description provided for @positionNotAccurate.
  ///
  /// In en, this message translates to:
  /// **'Position is not accurate'**
  String get positionNotAccurate;

  /// No description provided for @positionHint.
  ///
  /// In en, this message translates to:
  /// **'Fully cover the center of the camera.'**
  String get positionHint;

  /// No description provided for @weakSignal.
  ///
  /// In en, this message translates to:
  /// **'Signal is weak. Waiting for stability.'**
  String get weakSignal;

  /// No description provided for @stableFrames.
  ///
  /// In en, this message translates to:
  /// **'Stable frames'**
  String get stableFrames;

  /// No description provided for @measurementPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get measurementPaused;

  /// No description provided for @signalInterrupted.
  ///
  /// In en, this message translates to:
  /// **'Signal interrupted'**
  String get signalInterrupted;

  /// No description provided for @pauseCountdown.
  ///
  /// In en, this message translates to:
  /// **'Pause countdown'**
  String get pauseCountdown;

  /// No description provided for @generatingReport.
  ///
  /// In en, this message translates to:
  /// **'Generating report'**
  String get generatingReport;

  /// No description provided for @generatingReportDescription.
  ///
  /// In en, this message translates to:
  /// **'Analyzing rhythm intervals, signal quality, and stress reference metrics.'**
  String get generatingReportDescription;

  /// No description provided for @recordsTitle.
  ///
  /// In en, this message translates to:
  /// **'Records'**
  String get recordsTitle;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @daily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get daily;

  /// No description provided for @deep.
  ///
  /// In en, this message translates to:
  /// **'Deep'**
  String get deep;

  /// No description provided for @viewDetail.
  ///
  /// In en, this message translates to:
  /// **'View detail'**
  String get viewDetail;

  /// No description provided for @noDailyRecords.
  ///
  /// In en, this message translates to:
  /// **'No daily records yet'**
  String get noDailyRecords;

  /// No description provided for @noDailyRecordsDescription.
  ///
  /// In en, this message translates to:
  /// **'Daily reports will appear here after a successful measurement.'**
  String get noDailyRecordsDescription;

  /// No description provided for @reportDetail.
  ///
  /// In en, this message translates to:
  /// **'Report detail'**
  String get reportDetail;

  /// No description provided for @overallSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get overallSummary;

  /// No description provided for @dailySummaryText.
  ///
  /// In en, this message translates to:
  /// **'Your stress load is in the balanced range with stable rhythm. Use this as a reference for your current body rhythm.'**
  String get dailySummaryText;

  /// No description provided for @deepSummaryText.
  ///
  /// In en, this message translates to:
  /// **'Your stress load is elevated. Heart rate and short-term variability suggest more room for recovery.'**
  String get deepSummaryText;

  /// No description provided for @coreMetrics.
  ///
  /// In en, this message translates to:
  /// **'Core metrics'**
  String get coreMetrics;

  /// No description provided for @detailEvaluation.
  ///
  /// In en, this message translates to:
  /// **'Detailed evaluation'**
  String get detailEvaluation;

  /// No description provided for @averageHeartRateEvaluation.
  ///
  /// In en, this message translates to:
  /// **'Heart rate stayed in a moderate range during measurement.'**
  String get averageHeartRateEvaluation;

  /// No description provided for @recoveryEvaluation.
  ///
  /// In en, this message translates to:
  /// **'Recovery is relatively good. Keep regular rest and light activity.'**
  String get recoveryEvaluation;

  /// No description provided for @balanceEvaluation.
  ///
  /// In en, this message translates to:
  /// **'Balance is in a good range between stress load and recovery.'**
  String get balanceEvaluation;

  /// No description provided for @signalQuality.
  ///
  /// In en, this message translates to:
  /// **'Signal quality'**
  String get signalQuality;

  /// No description provided for @signalQualityEvaluation.
  ///
  /// In en, this message translates to:
  /// **'Finger coverage and waveform stability were good.'**
  String get signalQualityEvaluation;

  /// No description provided for @lifestyleAdvice.
  ///
  /// In en, this message translates to:
  /// **'Lifestyle suggestions'**
  String get lifestyleAdvice;

  /// No description provided for @adviceKeepRhythm.
  ///
  /// In en, this message translates to:
  /// **'Keep your current rhythm'**
  String get adviceKeepRhythm;

  /// No description provided for @adviceKeepRhythmDetail.
  ///
  /// In en, this message translates to:
  /// **'Maintain regular rest and light activity.'**
  String get adviceKeepRhythmDetail;

  /// No description provided for @adviceObserveTrend.
  ///
  /// In en, this message translates to:
  /// **'Observe the trend'**
  String get adviceObserveTrend;

  /// No description provided for @adviceObserveTrendDetail.
  ///
  /// In en, this message translates to:
  /// **'A single report reflects the current state. Continuous records are more useful.'**
  String get adviceObserveTrendDetail;

  /// No description provided for @deepMetrics.
  ///
  /// In en, this message translates to:
  /// **'Deep metrics'**
  String get deepMetrics;

  /// No description provided for @rriTrend.
  ///
  /// In en, this message translates to:
  /// **'RRI rhythm trend'**
  String get rriTrend;

  /// No description provided for @stressLoadTrend.
  ///
  /// In en, this message translates to:
  /// **'Stress load trend'**
  String get stressLoadTrend;

  /// No description provided for @averageRri.
  ///
  /// In en, this message translates to:
  /// **'Average RRI'**
  String get averageRri;

  /// No description provided for @rmssd.
  ///
  /// In en, this message translates to:
  /// **'RMSSD'**
  String get rmssd;

  /// No description provided for @rhythmStability.
  ///
  /// In en, this message translates to:
  /// **'Rhythm stability'**
  String get rhythmStability;

  /// No description provided for @parasympatheticActivity.
  ///
  /// In en, this message translates to:
  /// **'Parasympathetic activity'**
  String get parasympatheticActivity;

  /// No description provided for @sympatheticLoad.
  ///
  /// In en, this message translates to:
  /// **'Sympathetic load'**
  String get sympatheticLoad;

  /// No description provided for @getPro.
  ///
  /// In en, this message translates to:
  /// **'Get Pro'**
  String get getPro;

  /// No description provided for @proExpiresAt.
  ///
  /// In en, this message translates to:
  /// **'Pro expires on {date}'**
  String proExpiresAt(String date);

  /// No description provided for @restorePro.
  ///
  /// In en, this message translates to:
  /// **'Restore Pro'**
  String get restorePro;

  /// No description provided for @entitlementFreeReports.
  ///
  /// In en, this message translates to:
  /// **'Entitlement: {count} free reports left'**
  String entitlementFreeReports(int count);

  /// No description provided for @entitlementUnlimited.
  ///
  /// In en, this message translates to:
  /// **'Entitlement: unlimited reports'**
  String get entitlementUnlimited;

  /// No description provided for @switchLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change interface language'**
  String get switchLanguage;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @termsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsOfService;

  /// No description provided for @contactSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact Support'**
  String get contactSupport;

  /// No description provided for @deleteAllData.
  ///
  /// In en, this message translates to:
  /// **'Delete all data'**
  String get deleteAllData;

  /// No description provided for @shareApp.
  ///
  /// In en, this message translates to:
  /// **'Share app'**
  String get shareApp;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @questionOrSuggestion.
  ///
  /// In en, this message translates to:
  /// **'Question or suggestion'**
  String get questionOrSuggestion;

  /// No description provided for @supportPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Describe your issue or tell us what you want to improve.'**
  String get supportPlaceholder;

  /// No description provided for @supportHelper.
  ///
  /// In en, this message translates to:
  /// **'App version, platform, and anonymous account ID will be attached.'**
  String get supportHelper;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @deleteAllDataQuestion.
  ///
  /// In en, this message translates to:
  /// **'Delete all data?'**
  String get deleteAllDataQuestion;

  /// No description provided for @deleteAllDataDescription.
  ///
  /// In en, this message translates to:
  /// **'Measurement records, report history, anonymous account data, and server-side entitlement records will be deleted. Your App Store / Google Play subscription is still managed by the platform. Cancel renewal in system subscription settings if needed.'**
  String get deleteAllDataDescription;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirmDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get confirmDelete;

  /// No description provided for @versionFormat.
  ///
  /// In en, this message translates to:
  /// **'Version {version} ({build})'**
  String versionFormat(String version, String build);

  /// No description provided for @unlockPro.
  ///
  /// In en, this message translates to:
  /// **'Unlock Pro'**
  String get unlockPro;

  /// No description provided for @unlockProDescription.
  ///
  /// In en, this message translates to:
  /// **'Use deep measurement, full reports, and detailed rhythm analysis. Subscription is linked to the current Apple ID / Google account.'**
  String get unlockProDescription;

  /// No description provided for @pro.
  ///
  /// In en, this message translates to:
  /// **'PRO'**
  String get pro;

  /// No description provided for @free.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get free;

  /// No description provided for @fullReport.
  ///
  /// In en, this message translates to:
  /// **'Full report'**
  String get fullReport;

  /// No description provided for @deepMetricEvaluation.
  ///
  /// In en, this message translates to:
  /// **'Deep metric evaluation'**
  String get deepMetricEvaluation;

  /// No description provided for @reportHistorySaved.
  ///
  /// In en, this message translates to:
  /// **'Report history'**
  String get reportHistorySaved;

  /// No description provided for @restorePurchase.
  ///
  /// In en, this message translates to:
  /// **'Restore purchase'**
  String get restorePurchase;

  /// No description provided for @basic.
  ///
  /// In en, this message translates to:
  /// **'Basic'**
  String get basic;

  /// No description provided for @monthlyPlan.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthlyPlan;

  /// No description provided for @yearlyPlan.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get yearlyPlan;

  /// No description provided for @monthlyPlanDescription.
  ///
  /// In en, this message translates to:
  /// **'Flexible subscription, cancel anytime'**
  String get monthlyPlanDescription;

  /// No description provided for @yearlyPlanDescription.
  ///
  /// In en, this message translates to:
  /// **'Best for long-term trend tracking'**
  String get yearlyPlanDescription;

  /// No description provided for @betterValue.
  ///
  /// In en, this message translates to:
  /// **'Best value'**
  String get betterValue;

  /// No description provided for @continueText.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueText;

  /// No description provided for @autoRenewHint.
  ///
  /// In en, this message translates to:
  /// **'Auto-renewable. Cancel anytime.'**
  String get autoRenewHint;

  /// No description provided for @proActivated.
  ///
  /// In en, this message translates to:
  /// **'Pro activated'**
  String get proActivated;

  /// No description provided for @continueUsing.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueUsing;

  /// No description provided for @currentPlan.
  ///
  /// In en, this message translates to:
  /// **'Current plan'**
  String get currentPlan;

  /// No description provided for @expiresAt.
  ///
  /// In en, this message translates to:
  /// **'Expires'**
  String get expiresAt;

  /// No description provided for @entitlementStatus.
  ///
  /// In en, this message translates to:
  /// **'Entitlement'**
  String get entitlementStatus;

  /// No description provided for @restoreProDescription.
  ///
  /// In en, this message translates to:
  /// **'If you purchased with the current Apple ID / Google account, you can restore Pro.'**
  String get restoreProDescription;

  /// No description provided for @reSubscribe.
  ///
  /// In en, this message translates to:
  /// **'Subscribe again'**
  String get reSubscribe;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'month'**
  String get month;

  /// No description provided for @year.
  ///
  /// In en, this message translates to:
  /// **'year'**
  String get year;

  /// No description provided for @minimumDuration120s.
  ///
  /// In en, this message translates to:
  /// **'120s min'**
  String get minimumDuration120s;

  /// No description provided for @proOnly.
  ///
  /// In en, this message translates to:
  /// **'Pro only'**
  String get proOnly;

  /// No description provided for @minimumDuration45s.
  ///
  /// In en, this message translates to:
  /// **'45s min'**
  String get minimumDuration45s;

  /// No description provided for @deductSuccessOnly.
  ///
  /// In en, this message translates to:
  /// **'Success only'**
  String get deductSuccessOnly;

  /// No description provided for @averageRriEvaluation.
  ///
  /// In en, this message translates to:
  /// **'Average rhythm interval for this measurement.'**
  String get averageRriEvaluation;

  /// No description provided for @rmssdEvaluation.
  ///
  /// In en, this message translates to:
  /// **'Short-term variability is moderate to low.'**
  String get rmssdEvaluation;

  /// No description provided for @rhythmStabilityEvaluation.
  ///
  /// In en, this message translates to:
  /// **'Rhythm is usable but still has some variation.'**
  String get rhythmStabilityEvaluation;

  /// No description provided for @parasympatheticEvaluation.
  ///
  /// In en, this message translates to:
  /// **'Recovery activity is in the middle range.'**
  String get parasympatheticEvaluation;

  /// No description provided for @sympatheticLoadEvaluation.
  ///
  /// In en, this message translates to:
  /// **'Load is elevated. Consider recovery time.'**
  String get sympatheticLoadEvaluation;

  /// No description provided for @legalPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'This is a placeholder page. Formal content will be prepared before release.'**
  String get legalPlaceholder;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'da',
    'de',
    'en',
    'es',
    'fi',
    'fr',
    'it',
    'nl',
    'no',
    'pl',
    'pt',
    'sv',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'nl':
      return AppLocalizationsNl();
    case 'no':
      return AppLocalizationsNo();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'sv':
      return AppLocalizationsSv();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
