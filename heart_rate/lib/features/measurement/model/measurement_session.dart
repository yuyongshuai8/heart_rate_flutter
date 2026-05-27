import 'measurement_mode.dart';
import 'measurement_phase.dart';

/// 当前测量会话的 UI 快照，页面通过它渲染进度、状态和实时数值。
class MeasurementSession {
  const MeasurementSession({
    required this.mode,
    required this.phase,
    required this.elapsedSeconds,
    required this.totalSeconds,
    required this.validRriCount,
    required this.stableFrames,
    required this.pauseCountdown,
    required this.fingerDetected,
    required this.realTimeBpm,
    required this.signalStrength,
  });

  /// 构造默认会话，供页面初次进入时使用。
  factory MeasurementSession.initial({
    MeasurementMode mode = MeasurementMode.daily,
  }) {
    return MeasurementSession(
      mode: mode,
      phase: MeasurementPhase.idle,
      elapsedSeconds: 0,
      totalSeconds: mode.targetSeconds,
      validRriCount: 0,
      stableFrames: 0,
      pauseCountdown: 0,
      fingerDetected: false,
      realTimeBpm: 74,
      signalStrength: 0,
    );
  }

  /// 当前测量模式。
  final MeasurementMode mode;

  /// 当前采集阶段。
  final MeasurementPhase phase;

  /// 当前已经累计的虚拟采集时长，单位秒。
  final int elapsedSeconds;

  /// 本次模式的目标采集时长，单位秒。
  final int totalSeconds;

  /// 当前累计的有效 RRI 数。
  final int validRriCount;

  /// 当前连续稳定帧数，用于模拟锁定状态。
  final int stableFrames;

  /// 暂停后的倒计时秒数。
  final int pauseCountdown;

  /// 当前是否识别到稳定的手指遮挡。
  final bool fingerDetected;

  /// 当前实时心率，用于测量中展示。
  final int realTimeBpm;

  /// 当前信号强度评分。
  final int signalStrength;

  /// 进度百分比，已经按目标时长归一化。
  double get progress {
    if (totalSeconds <= 0) {
      return 0;
    }
    return elapsedSeconds / totalSeconds;
  }

  /// 是否已经处于会话运行中。
  bool get isRunning {
    return phase == MeasurementPhase.searching ||
        phase == MeasurementPhase.capturing ||
        phase == MeasurementPhase.paused;
  }

  /// 复制当前会话并替换局部字段。
  MeasurementSession copyWith({
    MeasurementMode? mode,
    MeasurementPhase? phase,
    int? elapsedSeconds,
    int? totalSeconds,
    int? validRriCount,
    int? stableFrames,
    int? pauseCountdown,
    bool? fingerDetected,
    int? realTimeBpm,
    int? signalStrength,
  }) {
    return MeasurementSession(
      mode: mode ?? this.mode,
      phase: phase ?? this.phase,
      elapsedSeconds: elapsedSeconds ?? this.elapsedSeconds,
      totalSeconds: totalSeconds ?? this.totalSeconds,
      validRriCount: validRriCount ?? this.validRriCount,
      stableFrames: stableFrames ?? this.stableFrames,
      pauseCountdown: pauseCountdown ?? this.pauseCountdown,
      fingerDetected: fingerDetected ?? this.fingerDetected,
      realTimeBpm: realTimeBpm ?? this.realTimeBpm,
      signalStrength: signalStrength ?? this.signalStrength,
    );
  }
}
