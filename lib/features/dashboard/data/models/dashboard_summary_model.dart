import 'package:equatable/equatable.dart';

class DashboardSummaryModel extends Equatable {
  final double currentGpa;
  final int enrolledCourses;
  final int creditHours;
  final String semester;
  final int year;

  const DashboardSummaryModel({
    required this.currentGpa,
    required this.enrolledCourses,
    required this.creditHours,
    required this.semester,
    required this.year,
  });

  factory DashboardSummaryModel.fromJson(Map<String, dynamic> json) {
    final student = json['student'] is Map<String, dynamic>
        ? json['student'] as Map<String, dynamic>
        : json;

    final statistics = json['statistics'] is Map<String, dynamic>
        ? json['statistics'] as Map<String, dynamic>
        : json;

    return DashboardSummaryModel(
      currentGpa: _toDouble(
        student['currentGPA'] ??
            student['currentGpa'] ??
            student['current_gpa'] ??
            json['currentGPA'] ??
            json['currentGpa'],
      ),
      enrolledCourses: _toInt(
        statistics['totalRegistrations'] ??
            statistics['enrolledCourses'] ??
            statistics['coursesCount'] ??
            json['enrolledCourses'],
      ),
      creditHours: _toInt(
        statistics['creditHours'] ??
            statistics['totalCreditHours'] ??
            json['creditHours'],
      ),
      semester: (json['semester'] ?? statistics['semester'] ?? 'winter')
          .toString(),
      year: _toInt(json['year'] ?? statistics['year'] ?? DateTime.now().year),
    );
  }

  DashboardSummaryModel copyWith({
    double? currentGpa,
    int? enrolledCourses,
    int? creditHours,
    String? semester,
    int? year,
  }) {
    return DashboardSummaryModel(
      currentGpa: currentGpa ?? this.currentGpa,
      enrolledCourses: enrolledCourses ?? this.enrolledCourses,
      creditHours: creditHours ?? this.creditHours,
      semester: semester ?? this.semester,
      year: year ?? this.year,
    );
  }

  static double _toDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  static int _toInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  Map<String, dynamic> toJson() {
    return {
      'currentGpa': currentGpa,
      'enrolledCourses': enrolledCourses,
      'creditHours': creditHours,
      'semester': semester,
      'year': year,
    };
  }

  @override
  List<Object?> get props => [
    currentGpa,
    enrolledCourses,
    creditHours,
    semester,
    year,
  ];
}
