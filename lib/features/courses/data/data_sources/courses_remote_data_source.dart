import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../models/course_model.dart';

class CoursesRemoteDataSource {
  final ApiClient _apiClient;

  CoursesRemoteDataSource(this._apiClient);

  Future<List<CourseModel>> getCourses({
    String? semester,
    String? search,
    int? creditHours,
  }) async {
    final queryParams = <String, dynamic>{};

    if (semester != null && semester.isNotEmpty) {
      queryParams['semester'] = semester;
    }

    if (search != null && search.isNotEmpty) {
      queryParams['search'] = search;
    }

    if (creditHours != null) {
      queryParams['creditHours'] = creditHours;
    }

    final response = await _apiClient.get(
      ApiEndpoints.courses,
      queryParameters: queryParams,
    );

    final responseData = response.data;

    final List<dynamic> coursesJson;

    if (responseData is Map<String, dynamic>) {
      coursesJson = responseData['data'] as List<dynamic>? ?? [];
    } else if (responseData is List<dynamic>) {
      coursesJson = responseData;
    } else {
      coursesJson = [];
    }

    return coursesJson
        .map((json) => CourseModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<CourseModel> getCourseById(int id) async {
    final response = await _apiClient.get(ApiEndpoints.courseById(id));

    final responseData = response.data;

    if (responseData is Map<String, dynamic> &&
        responseData.containsKey('data')) {
      return CourseModel.fromJson(responseData['data'] as Map<String, dynamic>);
    }

    return CourseModel.fromJson(responseData as Map<String, dynamic>);
  }

  Future<bool> checkPrerequisites(int courseId) async {
    final response = await _apiClient.get(
      ApiEndpoints.coursePrerequisitesCheck(courseId),
    );

    final responseData = response.data;

    if (responseData is Map<String, dynamic>) {
      return responseData['canRegister'] as bool? ?? true;
    }

    return true;
  }
}
