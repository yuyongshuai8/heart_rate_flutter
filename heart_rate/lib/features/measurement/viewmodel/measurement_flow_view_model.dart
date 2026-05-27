import 'dart:async';

import 'package:flutter/foundation.dart';

import '../model/camera_sample.dart';
import '../model/measurement_mode.dart';
import '../model/measurement_phase.dart';
import '../model/measurement_session.dart';
import '../service/measurement_analysis_service.dart';
import '../../reports/model/wellness_report.dart';

/// 测量流程 ViewModel，负责驱动准备页、采集页和分析页之间的状态流转。
class MeasurementFlowViewModel extends ChangeNotifier {
  MeasurementFlowViewModel({MeasurementAnalysisService? analysisService})
    : _analysisService = analysisService ?? MockMeasurementAnalysisService();

  /// 测量分析服务，当前为 mock，后续替换真实算法实现。
  final MeasurementAnalysisService _analysisService;

  /// 当前测量会话快照。
  MeasurementSession _session = MeasurementSession.initial();

  /// 当前会话的 mock 采样数据。
  List<CameraSample> _samples = const [];

  /// 用于驱动 mock 状态机的定时器。
  Timer? _timer;

  /// 当前 tick 计数。
  int _tick = 0;

  /// 当前模拟出的有效采集秒数；暂停阶段不增长。
  int _effectiveElapsedSeconds = 0;

  /// 是否已经完成过一次会话，避免重复进入完成分支。
  bool _hasCompleted = false;

  /// 当前会话快照。
  MeasurementSession get session => _session;

  /// 当前是否处于运行中。
  bool get isRunning => _session.isRunning;

  /// 启动一次新的测量会话。
  void startSession(MeasurementMode mode) {
    _timer?.cancel();
    _hasCompleted = false;
    _tick = 0;
    _effectiveElapsedSeconds = 0;
    _samples = _analysisService.buildMockSamples(mode);
    _session = MeasurementSession.initial(
      mode: mode,
    ).copyWith(phase: MeasurementPhase.searching, signalStrength: 34);
    notifyListeners();

    _timer = Timer.periodic(const Duration(milliseconds: 120), (_) {
      _advance();
    });
  }

  /// 手动停止本次会话。
  void stopSession() {
    _timer?.cancel();
    _timer = null;
    _session = _session.copyWith(phase: MeasurementPhase.failed);
    notifyListeners();
  }

  /// 生成最终报告并停止定时器，供分析页前保存历史记录使用。
  Future<WellnessReport> finishSession() async {
    _timer?.cancel();
    _timer = null;
    _hasCompleted = true;
    return _analysisService.buildMockReport(
      mode: _session.mode,
      samples: _samples,
    );
  }

  void _advance() {
    if (_hasCompleted) {
      return;
    }

    _tick += 1;

    final totalTicks = _session.mode == MeasurementMode.daily ? 24 : 36;
    final searchThreshold = 6;
    final pauseStart = _session.mode == MeasurementMode.daily ? -1 : 14;
    final pauseEnd = _session.mode == MeasurementMode.daily ? -1 : 17;
    final simulatedSecondStep = (_session.mode.targetSeconds / totalTicks)
        .ceil();

    if (_tick >= totalTicks) {
      _session = _session.copyWith(
        phase: MeasurementPhase.completed,
        elapsedSeconds: _session.mode.targetSeconds,
        validRriCount: _session.mode == MeasurementMode.daily ? 18 : 40,
        stableFrames: _session.mode == MeasurementMode.daily ? 12 : 18,
        fingerDetected: true,
        realTimeBpm: _session.mode == MeasurementMode.daily ? 72 : 84,
        signalStrength: 91,
        pauseCountdown: 0,
      );
      _hasCompleted = true;
      notifyListeners();
      return;
    }

    if (_tick <= searchThreshold) {
      _session = _session.copyWith(
        phase: MeasurementPhase.searching,
        elapsedSeconds: _effectiveElapsedSeconds,
        validRriCount: 0,
        stableFrames: _tick,
        pauseCountdown: 0,
        fingerDetected: false,
        realTimeBpm: 74,
        signalStrength: 32 + _tick * 7,
      );
      notifyListeners();
      return;
    }

    if (_tick >= pauseStart && _tick < pauseEnd) {
      _session = _session.copyWith(
        phase: MeasurementPhase.paused,
        elapsedSeconds: _effectiveElapsedSeconds,
        validRriCount: 0,
        stableFrames: 2,
        pauseCountdown: pauseEnd - _tick,
        fingerDetected: false,
        realTimeBpm: 0,
        signalStrength: 18,
      );
      notifyListeners();
      return;
    }

    final mode = _session.mode;
    final bpmBase = mode == MeasurementMode.daily ? 72 : 84;
    final bpmOffset = _tick % 4;
    final strengthBase = mode == MeasurementMode.daily ? 80 : 86;
    final validRriTarget = mode == MeasurementMode.daily ? 18 : 40;
    _effectiveElapsedSeconds = (_effectiveElapsedSeconds + simulatedSecondStep)
        .clamp(0, mode.targetSeconds);

    _session = _session.copyWith(
      phase: MeasurementPhase.capturing,
      elapsedSeconds: _effectiveElapsedSeconds,
      validRriCount:
          ((_effectiveElapsedSeconds / mode.targetSeconds) * validRriTarget)
              .round()
              .clamp(1, validRriTarget),
      stableFrames: 12 + (_tick % 5),
      pauseCountdown: 0,
      fingerDetected: true,
      realTimeBpm: bpmBase + bpmOffset,
      signalStrength: strengthBase + (_tick % 3),
    );
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
