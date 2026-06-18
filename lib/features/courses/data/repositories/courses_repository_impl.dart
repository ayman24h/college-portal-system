import '../data_sources/courses_remote_data_source.dart';
import '../data_sources/courses_mock_data_source.dart';
import '../models/course_model.dart';

class CoursesRepository {
  final CoursesRemoteDataSource _remoteDataSource;
  final CoursesMockDataSource _mockDataSource;
  final bool useMockData;

  CoursesRepository(
    this._remoteDataSource,
    this._mockDataSource, {
    this.useMockData = false,
  });

  Future<List<CourseModel>> getCourses({
    String? semester,
    String? search,
    int? creditHours,
  }) async {
    try {
      return useMockData
          ? await _mockDataSource.getCourses(
              semester: semester,
              search: search,
              creditHours: creditHours,
            )
          : await _remoteDataSource.getCourses(
              semester: semester,
              search: search,
              creditHours: creditHours,
            );
    } catch (e) {
      rethrow;
    }
  }

  Future<CourseModel> getCourseById(int id) async {
    try {
      return useMockData
          ? await _mockDataSource.getCourseById(id)
          : await _remoteDataSource.getCourseById(id);
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> checkPrerequisites(int courseId) async {
    try {
      return useMockData
          ? await _mockDataSource.checkPrerequisites(courseId)
          : await _remoteDataSource.checkPrerequisites(courseId);
    } catch (e) {
      rethrow;
    }
  }
}
