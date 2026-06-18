import 'package:equatable/equatable.dart';
import '../../data/models/course_model.dart';

abstract class CatalogState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CatalogInitial extends CatalogState {}

class CatalogLoading extends CatalogState {}

class CatalogLoaded extends CatalogState {
  final List<CourseModel> courses;
  final String? selectedSemester;
  final String? searchQuery;

  CatalogLoaded({
    required this.courses,
    this.selectedSemester,
    this.searchQuery,
  });

  @override
  List<Object?> get props => [courses, selectedSemester, searchQuery];
}

class CatalogError extends CatalogState {
  final String message;

  CatalogError(this.message);

  @override
  List<Object?> get props => [message];
}
