import 'package:equatable/equatable.dart';
import '../../data/models/week_model.dart';

abstract class ContentState extends Equatable {
  const ContentState();

  @override
  List<Object?> get props => [];
}

class ContentInitial extends ContentState {
  const ContentInitial();
}

class ContentLoading extends ContentState {
  const ContentLoading();
}

class ContentLoaded extends ContentState {
  final List<WeekModel> weeks;
  final String courseCode;
  final String courseName;

  const ContentLoaded({
    required this.weeks,
    required this.courseCode,
    required this.courseName,
  });

  @override
  List<Object?> get props => [weeks, courseCode, courseName];
}

class ContentError extends ContentState {
  final String message;

  const ContentError(this.message);

  @override
  List<Object?> get props => [message];
}