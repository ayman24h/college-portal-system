import 'package:equatable/equatable.dart';
import '../../data/models/dashboard_summary_model.dart';
import '../../data/models/registration_model.dart';
import '../../data/models/notice_model.dart';

abstract class DashboardState extends Equatable {
  @override
  List<Object?> get props => [];
}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardLoaded extends DashboardState {
  final DashboardSummaryModel summary;
  final List<RegistrationModel> registrations;
  final List<NoticeModel> notices;

  DashboardLoaded({
    required this.summary,
    required this.registrations,
    required this.notices,
  });

  @override
  List<Object?> get props => [summary, registrations, notices];
}

class DashboardError extends DashboardState {
  final String message;

  DashboardError(this.message);

  @override
  List<Object?> get props => [message];
}
