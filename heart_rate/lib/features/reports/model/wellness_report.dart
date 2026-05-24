import '../../measurement/model/measurement_mode.dart';
import 'report_level.dart';

/// 压力节律报告模型。当前由 mock 数据驱动，后续与 Go API 字段对齐。
class WellnessReport {
  const WellnessReport({
    required this.id,
    required this.createdAt,
    required this.mode,
    required this.level,
    required this.stressScore,
    required this.recoveryScore,
    required this.balanceScore,
    required this.averageBpm,
    required this.averageRri,
    required this.rmssd,
    required this.rhythmStability,
    required this.signalQuality,
    required this.confidence,
    required this.parasympatheticActivity,
    required this.sympatheticLoad,
  });

  /// 报告唯一 ID，由服务端保存报告时生成或确认。
  final String id;

  /// 报告创建时间，用于历史列表排序和详情展示。
  final DateTime createdAt;

  /// 本次报告对应的测量模式，决定详情页展示轻量或深度指标。
  final MeasurementMode mode;

  /// 压力等级，用于颜色、标题和区间表达。
  final ReportLevel level;

  /// 压力评分，范围建议为 0 到 100，分数越高表示压力负荷越高。
  final int stressScore;

  /// 恢复评分，范围建议为 0 到 100，分数越高表示恢复状态越好。
  final int recoveryScore;

  /// 自主神经平衡评分，范围建议为 0 到 100。
  final int balanceScore;

  /// 平均心率，单位 BPM。
  final int averageBpm;

  /// 平均搏动间期，单位 ms。
  final int averageRri;

  /// RMSSD，短时 HRV 指标，单位 ms。
  final int rmssd;

  /// 节律稳定性评分，范围建议为 0 到 100。
  final int rhythmStability;

  /// 信号质量评分，范围建议为 0 到 100。
  final int signalQuality;

  /// 报告可信度评分，范围建议为 0 到 100。
  final int confidence;

  /// 副交感活性评分，深度报告重点展示。
  final int parasympatheticActivity;

  /// 交感负荷评分，深度报告重点展示。
  final int sympatheticLoad;

  /// 将 Go API 报告字段转换为 App 内部报告模型。
  factory WellnessReport.fromJson(Map<String, dynamic> json) {
    return WellnessReport(
      id: json['id'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      mode: MeasurementMode.values.byName(json['measurementMode'] as String),
      level: ReportLevel.values.byName(json['level'] as String),
      stressScore: json['stressScore'] as int,
      recoveryScore: json['recoveryScore'] as int,
      balanceScore: json['autonomicBalanceScore'] as int,
      averageBpm: json['averageBPM'] as int,
      averageRri: json['averageRRI'] as int,
      rmssd: json['rmssd'] as int,
      rhythmStability: json['rhythmStabilityScore'] as int,
      signalQuality: json['signalQualityScore'] as int,
      confidence: json['confidenceScore'] as int,
      parasympatheticActivity: json['parasympatheticActivityScore'] as int,
      sympatheticLoad: json['sympatheticLoadScore'] as int,
    );
  }

  /// 生成创建报告请求体；测量算法接入后会把计算结果通过该结构提交给 Go API。
  Map<String, dynamic> toCreateJson() {
    return {
      'measurementMode': mode.name,
      'stressScore': stressScore,
      'autonomicBalanceScore': balanceScore,
      'recoveryScore': recoveryScore,
      'averageRRI': averageRri,
      'averageBPM': averageBpm,
      'rmssd': rmssd,
      'rhythmStabilityScore': rhythmStability,
      'signalQualityScore': signalQuality,
      'confidenceScore': confidence,
      'parasympatheticActivityScore': parasympatheticActivity,
      'sympatheticLoadScore': sympatheticLoad,
      'level': level.name,
    };
  }
}
