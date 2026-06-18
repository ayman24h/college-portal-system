import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/dashboard_summary_model.dart';
import '../../data/models/notice_model.dart';
import '../../data/models/registration_model.dart';
import '../../data/repositories/dashboard_repository_impl.dart';
import '../../../../core/errors/exceptions.dart';
import 'dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  final DashboardRepository _repository;

  DashboardCubit(this._repository) : super(DashboardInitial());

  Future<void> loadDashboard({String? semester, int? year}) async {
    emit(DashboardLoading());

    try {
      final results = await Future.wait<dynamic>([
        _repository.getStatistics(),
        _repository.getCurrentRegistrations(semester: semester, year: year),
        _repository.getNotices(),
      ]);

      final summary = results[0] as DashboardSummaryModel;
      final registrations = results[1] as List<RegistrationModel>;
      final notices = results[2] as List<NoticeModel>;

      final totalCreditHours = registrations.fold<int>(
        0,
        (sum, registration) => sum + registration.creditHours,
      );

      emit(
        DashboardLoaded(
          summary: summary.copyWith(
            enrolledCourses: registrations.length,
            creditHours: totalCreditHours,
          ),
          registrations: registrations,
          notices: notices,
        ),
      );
    } on NetworkException {
      emit(DashboardError('No internet connection'));
    } on UnauthorizedException {
      emit(DashboardError('Session expired. Please login again.'));
    } catch (e) {
      emit(DashboardError('Failed to load dashboard. Please try again.'));
    }
  }

  Future<void> refresh() async {
    await loadDashboard();
  }
}
