import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/errors/exceptions.dart';
import '../../data/models/content_item_model.dart';
import '../../data/models/week_model.dart';
import '../../data/repositories/content_repository_impl.dart';
import 'content_state.dart';

class ContentCubit extends Cubit<ContentState> {
  final ContentRepository _repository;

  ContentCubit(this._repository) : super(const ContentInitial());

  Future<void> loadCourseContent({
    required int courseId,
    required String courseCode,
    required String courseName,
  }) async {
    print('🟥 [ContentCubit] loadCourseContent START');
    print('🟥 [ContentCubit] courseId = $courseId');
    print('🟥 [ContentCubit] courseCode = $courseCode');
    print('🟥 [ContentCubit] courseName = $courseName');
    print('🟥 [ContentCubit] current state before loading = $state');

    emit(const ContentLoading());

    try {
      final weeks = await _repository.getCourseContent(courseId);

      print(
        '✅ [ContentCubit] weeks returned from repository = ${weeks.length}',
      );

      for (final week in weeks) {
        print(
          '✅ [ContentCubit] week before emit => '
          'id=${week.id}, '
          'title=${week.title}, '
          'content=${week.content.length}, '
          'completed=${week.completed}, '
          'total=${week.total}',
        );
      }

      emit(
        ContentLoaded(
          weeks: weeks,
          courseCode: courseCode,
          courseName: courseName,
        ),
      );

      print('✅ [ContentCubit] emitted ContentLoaded');
      print('🟥 [ContentCubit] loadCourseContent END');
    } on NetworkException catch (e) {
      print('❌ [ContentCubit] NetworkException = $e');
      emit(const ContentError('No internet connection'));
    } catch (e, stackTrace) {
      print('❌ [ContentCubit] ERROR = $e');
      print('❌ [ContentCubit] STACKTRACE = $stackTrace');
      emit(ContentError('Failed to load course content: $e'));
    }
  }

  void toggleContentCompletion(int weekId, int contentId) {
    if (state is ContentLoaded) {
      final currentState = state as ContentLoaded;

      final updatedWeeks = currentState.weeks.map((week) {
        if (week.id == weekId) {
          int completedIncrement = 0;

          final updatedContent = week.content.map((item) {
            if (item.id == contentId) {
              final newCompletionStatus = !item.isCompleted;
              completedIncrement = newCompletionStatus ? 1 : -1;

              return ContentItemModel(
                id: item.id,
                weekId: item.weekId,
                title: item.title,
                contentType: item.contentType,
                externalUrl: item.externalUrl,
                fileUrl: item.fileUrl,
                textContent: item.textContent,
                description: item.description,
                displayOrder: item.displayOrder,
                isCompleted: newCompletionStatus,
                completedAt: newCompletionStatus
                    ? DateTime.now().toString()
                    : null,
              );
            }
            return item;
          }).toList();

          return WeekModel(
            id: week.id,
            courseId: week.courseId,
            weekNumber: week.weekNumber,
            title: week.title,
            description: week.description,
            isPublished: week.isPublished,
            content: updatedContent,
            completed: (week.completed + completedIncrement).clamp(
              0,
              week.total,
            ),
            total: week.total,
          );
        }
        return week;
      }).toList();

      emit(
        ContentLoaded(
          weeks: updatedWeeks,
          courseCode: currentState.courseCode,
          courseName: currentState.courseName,
        ),
      );
    }
  }

  Future<void> refresh({
    required int courseId,
    required String courseCode,
    required String courseName,
  }) {
    print('🔁 [ContentCubit] refresh called');

    return loadCourseContent(
      courseId: courseId,
      courseCode: courseCode,
      courseName: courseName,
    );
  }
}
