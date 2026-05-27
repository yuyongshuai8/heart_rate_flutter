import '../model/camera_sample.dart';
import '../model/measurement_mode.dart';
import '../../reports/model/report_level.dart';
import '../../reports/model/wellness_report.dart';

/// 测量分析服务抽象层，后续真实 PPG / RRI 算法会替换当前 mock 实现。
abstract class MeasurementAnalysisService {
  /// 生成用于 UI 演示的假摄像头采样。
  List<CameraSample> buildMockSamples(MeasurementMode mode);

  /// 基于当前测量模式和采样结果，生成一份可保存的报告。
  Future<WellnessReport> buildMockReport({
    required MeasurementMode mode,
    required List<CameraSample> samples,
  });
}

/// 当前阶段的 mock 分析实现，先串通页面流程和报告落库。
class MockMeasurementAnalysisService implements MeasurementAnalysisService {
  @override
  List<CameraSample> buildMockSamples(MeasurementMode mode) {
    final now = DateTime.now();
    final count = mode == MeasurementMode.daily ? 28 : 44;
    return List.generate(count, (index) {
      final offset = index * 120;
      final isFingerDetected = index > 3;
      final red = mode == MeasurementMode.daily
          ? 0.56 + (index % 5) * 0.03
          : 0.60 + (index % 7) * 0.025;
      return CameraSample(
        timestamp: now.add(Duration(milliseconds: offset)),
        redChannelMean: red,
        greenChannelMean: red * 0.82,
        blueChannelMean: red * 0.68,
        brightness: isFingerDetected ? 0.24 : 0.08,
        isFingerDetected: isFingerDetected,
      );
    });
  }

  @override
  Future<WellnessReport> buildMockReport({
    required MeasurementMode mode,
    required List<CameraSample> samples,
  }) async {
    final now = DateTime.now();
    final level = mode == MeasurementMode.daily
        ? ReportLevel.balanced
        : ReportLevel.elevated;
    final report = mode == MeasurementMode.daily
        ? WellnessReport(
            id: 'daily-${now.millisecondsSinceEpoch}',
            createdAt: now,
            mode: mode,
            level: level,
            stressScore: 38,
            recoveryScore: 76,
            balanceScore: 71,
            averageBpm: 72,
            averageRri: 833,
            rmssd: 42,
            rhythmStability: 81,
            signalQuality: 89,
            confidence: 86,
            parasympatheticActivity: 63,
            sympatheticLoad: 36,
          )
        : WellnessReport(
            id: 'deep-${now.millisecondsSinceEpoch}',
            createdAt: now,
            mode: mode,
            level: level,
            stressScore: 71,
            recoveryScore: 51,
            balanceScore: 48,
            averageBpm: 84,
            averageRri: 714,
            rmssd: 31,
            rhythmStability: 64,
            signalQuality: 91,
            confidence: 91,
            parasympatheticActivity: 52,
            sympatheticLoad: 68,
          );

    await Future<void>.delayed(const Duration(milliseconds: 220));
    return report;
  }
}
