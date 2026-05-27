import 'package:flutter_test/flutter_test.dart';
import 'package:heart_rate/features/measurement/model/measurement_mode.dart';
import 'package:heart_rate/features/measurement/model/measurement_phase.dart';
import 'package:heart_rate/features/measurement/model/measurement_session.dart';
import 'package:heart_rate/features/measurement/service/measurement_analysis_service.dart';
import 'package:heart_rate/features/reports/model/report_level.dart';

void main() {
  test('measurement session uses mode target seconds for progress', () {
    final session = MeasurementSession.initial(mode: MeasurementMode.deep)
        .copyWith(
          phase: MeasurementPhase.capturing,
          elapsedSeconds: 90,
        );

    expect(session.totalSeconds, 180);
    expect(session.progress, 0.5);
    expect(session.isRunning, isTrue);
  });

  test('mock measurement analysis creates mode-specific reports', () async {
    final service = MockMeasurementAnalysisService();
    final samples = service.buildMockSamples(MeasurementMode.daily);

    final dailyReport = await service.buildMockReport(
      mode: MeasurementMode.daily,
      samples: samples,
    );
    final deepReport = await service.buildMockReport(
      mode: MeasurementMode.deep,
      samples: samples,
    );

    expect(samples.where((sample) => sample.isFingerDetected), isNotEmpty);
    expect(dailyReport.mode, MeasurementMode.daily);
    expect(dailyReport.level, ReportLevel.balanced);
    expect(deepReport.mode, MeasurementMode.deep);
    expect(deepReport.level, ReportLevel.elevated);
  });
}
