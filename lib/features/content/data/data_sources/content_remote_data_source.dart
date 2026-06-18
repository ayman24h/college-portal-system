import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../models/week_model.dart';

class ContentRemoteDataSource {
  final ApiClient _apiClient;

  ContentRemoteDataSource(this._apiClient);

  Future<List<WeekModel>> getCourseContent(int courseId) async {
    print('🟦 [ContentRemoteDataSource] getCourseContent START');
    print('🟦 [ContentRemoteDataSource] courseId = $courseId');

    final response = await _apiClient.get(
      ApiEndpoints.courseContent(courseId),
    );

    print('🟦 [ContentRemoteDataSource] response.data runtimeType = ${response.data.runtimeType}');
    print('🟦 [ContentRemoteDataSource] response.data = ${response.data}');

    final data = response.data;

    if (data is! Map) {
      print('❌ [ContentRemoteDataSource] data is NOT Map');
      return [];
    }

    print('✅ [ContentRemoteDataSource] data is Map');

    final weeksData = data['weeks'];

    print('🟦 [ContentRemoteDataSource] weeksData runtimeType = ${weeksData.runtimeType}');
    print('🟦 [ContentRemoteDataSource] weeksData = $weeksData');

    if (weeksData is! List) {
      print('❌ [ContentRemoteDataSource] weeksData is NOT List');
      return [];
    }

    print('✅ [ContentRemoteDataSource] weeksData length = ${weeksData.length}');

    final weeks = weeksData
        .whereType<Map>()
        .map((json) {
          print('🟨 [ContentRemoteDataSource] mapping week item = $json');
          return WeekModel.fromJson(Map<String, dynamic>.from(json));
        })
        .toList();

    print('✅ [ContentRemoteDataSource] parsed weeks length = ${weeks.length}');

    for (final week in weeks) {
      print(
        '✅ [ContentRemoteDataSource] parsed week => '
        'id=${week.id}, '
        'title=${week.title}, '
        'content=${week.content.length}, '
        'completed=${week.completed}, '
        'total=${week.total}',
      );
    }

    print('🟦 [ContentRemoteDataSource] getCourseContent END');

    return weeks;
  }
}