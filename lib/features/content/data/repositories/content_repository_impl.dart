import '../data_sources/content_remote_data_source.dart';
import '../models/week_model.dart';

class ContentRepository {
  final ContentRemoteDataSource _remoteDataSource;

  ContentRepository(this._remoteDataSource);

  Future<List<WeekModel>> getCourseContent(int courseId) async {
    print('🟪 [ContentRepository] getCourseContent START');
    print('🟪 [ContentRepository] courseId = $courseId');

    final weeks = await _remoteDataSource.getCourseContent(courseId);

    print('✅ [ContentRepository] weeks length = ${weeks.length}');

    for (final week in weeks) {
      print(
        '✅ [ContentRepository] week => '
        'title=${week.title}, '
        'content=${week.content.length}, '
        'completed=${week.completed}, '
        'total=${week.total}',
      );
    }

    print('🟪 [ContentRepository] getCourseContent END');

    return weeks;
  }
}