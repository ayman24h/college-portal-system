import '../data_sources/dashboard_remote_data_source.dart';
import '../data_sources/dashboard_mock_data_source.dart';
import '../models/dashboard_summary_model.dart';
import '../models/registration_model.dart';
import '../models/notice_model.dart';

class DashboardRepository {
  final DashboardRemoteDataSource _remoteDataSource;
  final DashboardMockDataSource _mockDataSource;
  final bool useMockData;

  DashboardRepository(
    this._remoteDataSource,
    this._mockDataSource, {
    this.useMockData = false,
  });

  Future<DashboardSummaryModel> getStatistics() async {
    try {
      return useMockData
          ? await _mockDataSource.getStatistics()
          : await _remoteDataSource.getStatistics();
    } catch (e) {
      rethrow;
    }
  }

  Future<List<RegistrationModel>> getCurrentRegistrations({
    String? semester,
    int? year,
  }) async {
    try {
      return useMockData
          ? await _mockDataSource.getCurrentRegistrations(
              semester: semester,
              year: year,
            )
          : await _remoteDataSource.getCurrentRegistrations(
              semester: semester,
              year: year,
            );
    } catch (e) {
      rethrow;
    }
  }

  Future<List<NoticeModel>> getNotices() async {
    try {
      return useMockData
          ? await _mockDataSource.getNotices()
          : await _remoteDataSource.getNotices();
    } catch (e) {
      rethrow;
    }
  }
}
