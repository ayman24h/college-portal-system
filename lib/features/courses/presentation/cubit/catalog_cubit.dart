import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/exceptions.dart';
import '../../data/repositories/courses_repository_impl.dart';
import 'catalog_state.dart';

class CatalogCubit extends Cubit<CatalogState> {
  final CoursesRepository _repository;

  CatalogCubit(this._repository) : super(CatalogInitial());

  String? _currentSemester;
  String? _currentSearch;
  int? _currentCreditHours;

  Future<void> loadCourses({
    String? semester,
    String? search,
    int? creditHours,
  }) async {
    emit(CatalogLoading());

    _currentSemester = _normalizeSemester(semester);
    _currentSearch = _normalizeSearch(search);
    _currentCreditHours = creditHours;

    try {
      debugPrint('========== CATALOG LOAD START ==========');
      debugPrint('semester: $_currentSemester');
      debugPrint('search: $_currentSearch');
      debugPrint('creditHours: $_currentCreditHours');

      final courses = await _repository.getCourses(
        semester: _currentSemester,
        search: _currentSearch,
        creditHours: _currentCreditHours,
      );

      debugPrint('COURSES RECEIVED: ${courses.length}');
      debugPrint('COURSES: $courses');
      debugPrint('EMIT CATALOG LOADED');

      emit(
        CatalogLoaded(
          courses: courses,
          selectedSemester: _currentSemester,
          searchQuery: _currentSearch,
        ),
      );
    } on NetworkException catch (e, s) {
      debugPrint('CATALOG NETWORK ERROR: $e');
      debugPrintStack(stackTrace: s);

      emit(CatalogError('No internet connection'));
    } catch (e, s) {
      debugPrint('CATALOG ERROR: $e');
      debugPrintStack(stackTrace: s);

      emit(CatalogError('Failed to load courses. Please try again.'));
    }
  }

  Future<void> filterBySemester(String? semester) async {
    await loadCourses(
      semester: semester,
      search: _currentSearch,
      creditHours: _currentCreditHours,
    );
  }

  Future<void> searchCourses(String query) async {
    await loadCourses(
      semester: _currentSemester,
      search: query,
      creditHours: _currentCreditHours,
    );
  }

  Future<void> filterByCreditHours(int? creditHours) async {
    await loadCourses(
      semester: _currentSemester,
      search: _currentSearch,
      creditHours: creditHours,
    );
  }

  Future<void> refresh() async {
    await loadCourses(
      semester: _currentSemester,
      search: _currentSearch,
      creditHours: _currentCreditHours,
    );
  }

  String? _normalizeSemester(String? semester) {
    if (semester == null) return null;

    final value = semester.trim();

    if (value.isEmpty) return null;
    if (value.toLowerCase() == 'all') return null;
    if (value.toLowerCase() == 'all semesters') return null;

    return value.toLowerCase();
  }

  String? _normalizeSearch(String? search) {
    if (search == null) return null;

    final value = search.trim();

    return value.isEmpty ? null : value;
  }
}
