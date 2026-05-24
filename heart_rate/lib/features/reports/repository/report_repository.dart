import '../../../core/network/api_client.dart';
import '../../../core/network/api_endpoints.dart';
import '../../measurement/model/measurement_mode.dart';
import '../model/report_level.dart';
import '../model/wellness_report.dart';

/// 报告数据仓库接口。后续替换为 Go API 实现。
abstract class ReportRepository {
  /// 获取当前匿名账号的报告列表，默认按创建时间倒序返回。
  Future<List<WellnessReport>> fetchReports();

  /// 根据报告 ID 获取单条报告详情；本地找不到时返回 null。
  Future<WellnessReport?> fetchReport(String reportId);

  /// 创建并保存报告；成功后返回服务端确认的报告模型。
  Future<WellnessReport> createReport(WellnessReport report);
}

/// Mock 报告仓库，用于 UI 和流程先行开发。
class MockReportRepository implements ReportRepository {
  /// mock 报告缓存，用于模拟创建报告后列表立即更新。
  List<WellnessReport>? _cachedReports;

  /// 返回 mock 报告列表，首次调用时构造本地假数据。
  @override
  Future<List<WellnessReport>> fetchReports() async {
    _cachedReports ??= _buildReports();
    return _cachedReports!;
  }

  /// 在 mock 列表中查找指定报告。
  @override
  Future<WellnessReport?> fetchReport(String reportId) async {
    final reports = await fetchReports();
    for (final report in reports) {
      if (report.id == reportId) {
        return report;
      }
    }
    return null;
  }

  /// 模拟报告保存，把新报告插入列表最前面。
  @override
  Future<WellnessReport> createReport(WellnessReport report) async {
    final reports = await fetchReports();
    _cachedReports = [report, ...reports];
    return report;
  }

  /// 构造 UI 开发阶段使用的报告假数据。
  List<WellnessReport> _buildReports() {
    return [
      WellnessReport(
        id: 'daily-balanced',
        createdAt: DateTime(2026, 5, 24, 9, 42),
        mode: MeasurementMode.daily,
        level: ReportLevel.balanced,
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
      ),
      WellnessReport(
        id: 'deep-elevated',
        createdAt: DateTime(2026, 5, 23, 22, 18),
        mode: MeasurementMode.deep,
        level: ReportLevel.elevated,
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
      ),
      WellnessReport(
        id: 'daily-calm',
        createdAt: DateTime(2026, 5, 20, 8, 10),
        mode: MeasurementMode.daily,
        level: ReportLevel.calm,
        stressScore: 24,
        recoveryScore: 82,
        balanceScore: 78,
        averageBpm: 67,
        averageRri: 895,
        rmssd: 48,
        rhythmStability: 86,
        signalQuality: 84,
        confidence: 84,
        parasympatheticActivity: 70,
        sympatheticLoad: 24,
      ),
    ];
  }
}

/// Go API 报告仓库。服务端就绪后切换到该实现。
class ApiReportRepository implements ReportRepository {
  ApiReportRepository(this._apiClient);

  /// Go API 客户端，用于读取和保存报告。
  final ApiClient _apiClient;

  /// 调用报告列表接口。
  @override
  Future<List<WellnessReport>> fetchReports() {
    return _apiClient.getData<List<WellnessReport>>(
      ApiEndpoints.reports,
      parseData: (json) {
        final list = json as List<dynamic>;
        return list
            .cast<Map<String, dynamic>>()
            .map(WellnessReport.fromJson)
            .toList();
      },
    );
  }

  /// 调用报告详情接口。
  @override
  Future<WellnessReport?> fetchReport(String reportId) {
    return _apiClient.getData<WellnessReport>(
      ApiEndpoints.reportDetail(reportId),
      parseData: (json) =>
          WellnessReport.fromJson(json as Map<String, dynamic>),
    );
  }

  /// 调用创建报告接口；服务端负责扣减免费次数或确认 Pro 权益。
  @override
  Future<WellnessReport> createReport(WellnessReport report) {
    return _apiClient.postData<WellnessReport>(
      ApiEndpoints.reports,
      body: report.toCreateJson(),
      parseData: (json) =>
          WellnessReport.fromJson(json as Map<String, dynamic>),
    );
  }
}
