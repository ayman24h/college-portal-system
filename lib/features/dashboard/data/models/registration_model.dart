import 'package:equatable/equatable.dart';

class RegistrationModel extends Equatable {
  final int id;
  final int courseId;
  final String courseCode;
  final String courseName;
  final int creditHours;
  final String semester;
  final int year;
  final String paymentStatus; // 'pending' | 'paid' | 'failed' | 'refunded'
  final String? grade; // 'A' | 'B' | 'C' | 'D' | 'F' | 'I' | 'W' | null
  final double amount;

  const RegistrationModel({
    required this.id,
    required this.courseId,
    required this.courseCode,
    required this.courseName,
    required this.creditHours,
    required this.semester,
    required this.year,
    required this.paymentStatus,
    this.grade,
    required this.amount,
  });

  bool get isPaid => paymentStatus == 'paid';
  bool get isPending => paymentStatus == 'pending';

  String get statusDisplay {
    if (paymentStatus == 'paid') return 'Paid';
    if (paymentStatus == 'pending') return 'Pending';
    if (paymentStatus == 'failed') return 'Failed';
    return 'Refunded';
  }

  factory RegistrationModel.fromJson(Map<String, dynamic> json) {
    // Handle nested course object
    final course = json['course'] as Map<String, dynamic>?;

    return RegistrationModel(
      id: json['id'] as int,
      courseId: json['courseId'] as int,
      courseCode: course?['courseCode'] ?? json['courseCode'] ?? '',
      courseName: course?['courseName'] ?? json['courseName'] ?? '',
      creditHours: course?['creditHours'] ?? json['creditHours'] ?? 0,
      semester: json['semester'] as String,
      year: json['year'] as int,
      paymentStatus: json['paymentStatus'] as String,
      grade: json['grade'] as String?,
      amount: (json['amount'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'courseId': courseId,
      'courseCode': courseCode,
      'courseName': courseName,
      'creditHours': creditHours,
      'semester': semester,
      'year': year,
      'paymentStatus': paymentStatus,
      'grade': grade,
      'amount': amount,
    };
  }

  @override
  List<Object?> get props => [
    id,
    courseId,
    courseCode,
    courseName,
    creditHours,
    semester,
    year,
    paymentStatus,
    grade,
    amount,
  ];
}
