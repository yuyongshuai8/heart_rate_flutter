import 'package:flutter/foundation.dart';

import '../../measurement/model/measurement_mode.dart';
import '../model/wellness_report.dart';
import '../repository/report_repository.dart';

/// 检测记录 ViewModel，负责报告列表筛选和详情查询。
class ReportHistoryViewModel extends ChangeNotifier {
  ReportHistoryViewModel({ReportRepository? repository})
    : _repository = repository ?? MockReportRepository();

  /// 报告仓库，当前默认 mock，服务端接入后可替换为 ApiReportRepository。
  final ReportRepository _repository;

  /// 当前已加载的完整报告列表。
  List<WellnessReport> _reports = [];

  /// 当前列表筛选条件；null 表示展示全部。
  MeasurementMode? _filterMode;

  /// 是否已经完成首次加载，避免首页和记录页重复触发请求。
  bool _hasLoaded = false;

  /// 根据当前筛选条件返回用于 UI 展示的报告列表。
  List<WellnessReport> get reports {
    if (_filterMode == null) {
      return _reports;
    }
    return _reports.where((report) => report.mode == _filterMode).toList();
  }

  /// 当前筛选模式，供筛选 Tab 判断选中状态。
  MeasurementMode? get filterMode => _filterMode;

  /// 最近一次报告，用于首页展示最近状态。
  WellnessReport? get latestReport {
    if (_reports.isEmpty) {
      return null;
    }
    return _reports.first;
  }

  /// 首次进入相关页面时加载报告；后续由刷新或服务端监听机制接管。
  Future<void> loadReportsIfNeeded() async {
    if (_hasLoaded) {
      return;
    }

    _hasLoaded = true;
    await loadReports();
  }

  /// 重新从仓库读取报告列表，后续可替换为 Go API 请求。
  Future<void> loadReports() async {
    _reports = await _repository.fetchReports();
    notifyListeners();
  }

  /// 设置报告列表筛选条件。
  void setFilterMode(MeasurementMode? mode) {
    _filterMode = mode;
    notifyListeners();
  }

  /// 从当前内存列表中查找报告详情，避免详情页重复请求。
  WellnessReport? findReport(String id) {
    for (final report in _reports) {
      if (report.id == id) {
        return report;
      }
    }
    return null;
  }

  /// 测量完成后保存报告的入口。当前 mock 直接插入列表，Go API 接入后由服务端返回最终 reportId。
  Future<WellnessReport> saveReport(WellnessReport report) async {
    final savedReport = await _repository.createReport(report);
    await loadReports();
    return savedReport;
  }
}
