import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../models/dashboard_summary_model.dart';
import '../models/registration_model.dart';
import '../models/notice_model.dart';

class DashboardRemoteDataSource {
  final ApiClient _apiClient;

  DashboardRemoteDataSource(this._apiClient);

  Future<DashboardSummaryModel> getStatistics() async {
    final response = await _apiClient.get(ApiEndpoints.studentsMeStatistics);

    final data = response.data as Map<String, dynamic>;

    return DashboardSummaryModel.fromJson(data);
  }

  Future<List<RegistrationModel>> getCurrentRegistrations({
    String? semester,
    int? year,
  }) async {
    final queryParams = <String, dynamic>{};

    if (semester != null) queryParams['semester'] = semester;
    if (year != null) queryParams['year'] = year;

    final response = await _apiClient.get(
      ApiEndpoints.registrationsMe,
      queryParameters: queryParams,
    );

    final data = response.data as List<dynamic>;

    return data
        .map((json) => RegistrationModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<List<NoticeModel>> getNotices() async {
    await Future.delayed(const Duration(milliseconds: 500));

    return const [
      NoticeModel(
        title: 'Registration Reminder',
        description:
            'Summer semester registration opens December 15th. Plan your courses early.',
        date: 'December 1, 2024',
      ),
      NoticeModel(
        title: 'Academic Calendar',
        description:
            'Winter break: December 20 - January 8. Classes resume January 9th.',
        date: 'November 28, 2024',
      ),
      NoticeModel(
        title: 'Graduation Application',
        description:
            'Applications for May graduation are due February 1st, 2024.',
        date: 'November 15, 2024',
      ),
    ];
  }
}
