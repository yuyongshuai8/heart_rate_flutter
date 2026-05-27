// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => '心率压力';

  @override
  String get tabMeasure => '测量';

  @override
  String get tabHistory => '记录';

  @override
  String get tabMe => '我的';

  @override
  String get today => '今天';

  @override
  String get readyToMeasure => '准备测量';

  @override
  String get lastStatusYesterday => '最近一次状态 · 昨天 22:18';

  @override
  String get stressLoadElevated => '压力负荷偏高';

  @override
  String get stressBalanced => '压力处于平衡区间';

  @override
  String get stressLow => '压力水平较低';

  @override
  String get stressScore => '压力评分';

  @override
  String get calm => '平静';

  @override
  String get balanced => '平衡';

  @override
  String get elevated => '偏高';

  @override
  String get averageBpm => '平均 BPM';

  @override
  String get recoveryScore => '恢复评分';

  @override
  String get confidence => '可信度';

  @override
  String get dailyMeasurement => '日常测量';

  @override
  String get dailyMeasurementDescription => '约 75 秒，快速了解状态';

  @override
  String get deepMeasurement => '深度测量';

  @override
  String get deepMeasurementDescription => '约 180 秒，生成完整报告';

  @override
  String get locked => '锁定';

  @override
  String get startDailyMeasurement => '开始日常测量';

  @override
  String get startDeepMeasurement => '开始深度测量';

  @override
  String get anonymousUser => '匿名用户';

  @override
  String freeReportsLeft(int count) {
    return '剩余免费报告 $count 次';
  }

  @override
  String get proActive => 'Pro 已激活';

  @override
  String get proYearlyActive => '年卡已激活';

  @override
  String get measurementPreparation => '测量准备';

  @override
  String get dailyMeasurementDuration => '日常测量 · 约 75 秒';

  @override
  String get keepStill => '保持安静坐姿';

  @override
  String get measurementTip => '测量时请轻贴摄像头和闪光灯，避免用力按压。';

  @override
  String get openCameraAndStart => '打开摄像头并开始';

  @override
  String get searchingSignal => '寻找信号';

  @override
  String get coverCamera => '请覆盖摄像头';

  @override
  String get coverCameraHint => '将手指同时覆盖后置摄像头和闪光灯';

  @override
  String get fingerCoverage => '手指覆盖';

  @override
  String get notDetected => '未检测到';

  @override
  String get capturing => '正在采集';

  @override
  String get stableSignal => '信号稳定，请保持不动';

  @override
  String get realTimeBpm => '实时 BPM';

  @override
  String get captureProgress => '采集进度';

  @override
  String get signalStrength => '信号强度';

  @override
  String get good => '良好';

  @override
  String get validRri => '有效 RRI';

  @override
  String get adjustPosition => '调整位置';

  @override
  String get positionNotAccurate => '位置不够准确';

  @override
  String get positionHint => '请让手指完全覆盖摄像头中心区域';

  @override
  String get weakSignal => '信号偏弱，正在等待稳定';

  @override
  String get stableFrames => '连续稳定帧';

  @override
  String get measurementPaused => '采集暂停';

  @override
  String get signalInterrupted => '信号中断';

  @override
  String get pauseCountdown => '暂停倒计时';

  @override
  String get generatingReport => '正在生成报告';

  @override
  String get generatingReportDescription => '正在分析节律间隔、信号质量和压力参考指标。';

  @override
  String get recordsTitle => '检测记录';

  @override
  String get all => '全部';

  @override
  String get daily => '日常';

  @override
  String get deep => '深度';

  @override
  String get viewDetail => '查看详情';

  @override
  String get noDailyRecords => '还没有日常测量记录';

  @override
  String get noDailyRecordsDescription => '完成一次日常测量后，报告会自动显示在这里。';

  @override
  String get reportDetail => '报告详情';

  @override
  String get overallSummary => '总评价';

  @override
  String get dailySummaryText => '本次压力负荷处于平衡区间，节律稳定性较好。你可以将该结果作为当前身体节律状态的参考。';

  @override
  String get deepSummaryText => '本次压力负荷偏高，平均心率和短时变异性提示当前恢复空间较大。';

  @override
  String get coreMetrics => '核心指标';

  @override
  String get detailEvaluation => '细项评价';

  @override
  String get averageHeartRateEvaluation => '测量期间心率处于适中水平。';

  @override
  String get recoveryEvaluation => '恢复状态较好，适合保持规律休息和轻度活动。';

  @override
  String get balanceEvaluation => '当前平衡度处于较好范围，说明压力负荷和恢复状态之间较为协调。';

  @override
  String get signalQuality => '信号质量';

  @override
  String get signalQualityEvaluation => '本次手指覆盖和波形稳定性较好。';

  @override
  String get lifestyleAdvice => '生活方式建议';

  @override
  String get adviceKeepRhythm => '保持当前节奏';

  @override
  String get adviceKeepRhythmDetail => '当前压力评分处于平衡区间，建议维持规律作息和轻度活动。';

  @override
  String get adviceObserveTrend => '持续观察趋势';

  @override
  String get adviceObserveTrendDetail => '单次报告只代表当前状态，连续记录更有助于观察压力趋势。';

  @override
  String get deepMetrics => '深度指标';

  @override
  String get rriTrend => 'RRI 节律趋势';

  @override
  String get stressLoadTrend => '压力负荷变化';

  @override
  String get averageRri => '平均 RRI';

  @override
  String get rmssd => 'RMSSD';

  @override
  String get rhythmStability => '节律稳定性';

  @override
  String get parasympatheticActivity => '副交感活性';

  @override
  String get sympatheticLoad => '交感负荷';

  @override
  String get getPro => '获取专业版';

  @override
  String proExpiresAt(String date) {
    return 'Pro到期时间为 $date';
  }

  @override
  String get restorePro => '恢复购买Pro';

  @override
  String entitlementFreeReports(int count) {
    return '订阅与权益：剩余免费报告 $count 次';
  }

  @override
  String get entitlementUnlimited => '订阅与权益：报告不限使用';

  @override
  String get switchLanguage => '切换界面语言';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get termsOfService => '服务条款';

  @override
  String get contactSupport => '联系客服';

  @override
  String get deleteAllData => '删除所有数据';

  @override
  String get shareApp => '分享应用';

  @override
  String get about => '关于';

  @override
  String get questionOrSuggestion => '问题或建议';

  @override
  String get supportPlaceholder => '请描述你遇到的问题，或告诉我们你希望改进的地方。';

  @override
  String get supportHelper => '提交时会附带 App 版本、平台和匿名账户 ID，帮助我们定位问题。';

  @override
  String get submit => '提交';

  @override
  String get deleteAllDataQuestion => '删除所有数据？';

  @override
  String get deleteAllDataDescription =>
      '删除后，测量记录、报告历史、匿名账户数据和服务端权益记录将被删除。你的 App Store / Google Play 订阅仍由对应平台管理，如需取消续订，请前往系统订阅管理。';

  @override
  String get cancel => '取消';

  @override
  String get confirmDelete => '确认删除';

  @override
  String versionFormat(String version, String build) {
    return '版本 $version（$build）';
  }

  @override
  String get unlockPro => '解锁专业版';

  @override
  String get unlockProDescription =>
      '使用深度测量、完整报告和更详细的节律分析。订阅权益绑定当前 Apple ID / Google 账号。';

  @override
  String get pro => 'Pro';

  @override
  String get free => '免费';

  @override
  String get fullReport => '完整报告';

  @override
  String get deepMetricEvaluation => '深度指标评价';

  @override
  String get reportHistorySaved => '报告历史保存';

  @override
  String get restorePurchase => '恢复购买';

  @override
  String get basic => '基础';

  @override
  String get monthlyPlan => '月卡';

  @override
  String get yearlyPlan => '年卡';

  @override
  String get monthlyPlanDescription => '灵活订阅，随时取消';

  @override
  String get yearlyPlanDescription => '适合长期记录趋势';

  @override
  String get betterValue => '更优惠';

  @override
  String get continueText => '继续';

  @override
  String get autoRenewHint => '自动续订，可随时取消';

  @override
  String get proActivated => '专业版已激活';

  @override
  String get continueUsing => '继续使用';

  @override
  String get currentPlan => '当前方案';

  @override
  String get expiresAt => '到期时间';

  @override
  String get entitlementStatus => '权益状态';

  @override
  String get restoreProDescription =>
      '如果你已通过当前 Apple ID / Google 账号购买过订阅，可以恢复专业版权益。';

  @override
  String get reSubscribe => '重新订阅';

  @override
  String get month => '月';

  @override
  String get year => '年';

  @override
  String get minimumDuration120s => '至少 120 秒';

  @override
  String get proOnly => '仅 Pro 可用';

  @override
  String get minimumDuration45s => '至少 45 秒';

  @override
  String get deductSuccessOnly => '仅成功扣减';

  @override
  String get averageRriEvaluation => '本次测量的平均搏动间隔。';

  @override
  String get rmssdEvaluation => '短时变异性处于中低范围。';

  @override
  String get rhythmStabilityEvaluation => '节律可用于参考，但仍存在一定波动。';

  @override
  String get parasympatheticEvaluation => '恢复相关活性处于中等范围。';

  @override
  String get sympatheticLoadEvaluation => '负荷偏高，建议预留恢复时间。';

  @override
  String get legalPlaceholder => '这是占位页面，正式内容会在发布前补充。';
}
