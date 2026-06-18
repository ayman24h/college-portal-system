import 'package:equatable/equatable.dart';

class ReceiptModel extends Equatable {
  final int paymentId;
  final String studentId;
  final String studentName;
  final String semester;
  final int year;
  final List<ReceiptCourse> courses;
  final int totalCredits;
  final double pricePerCredit;
  final double totalAmount;
  final String paymentMethod;
  final String paymentStatus;
  final DateTime transactionDate;

  const ReceiptModel({
    required this.paymentId,
    required this.studentId,
    required this.studentName,
    required this.semester,
    required this.year,
    required this.courses,
    required this.totalCredits,
    required this.pricePerCredit,
    required this.totalAmount,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.transactionDate,
  });

  @override
  List<Object?> get props => [
    paymentId,
    studentId,
    studentName,
    semester,
    year,
    courses,
    totalCredits,
    pricePerCredit,
    totalAmount,
    paymentMethod,
    paymentStatus,
    transactionDate,
  ];
}

class ReceiptCourse extends Equatable {
  final String courseCode;
  final String courseName;
  final int creditHours;
  final double price;

  const ReceiptCourse({
    required this.courseCode,
    required this.courseName,
    required this.creditHours,
    required this.price,
  });

  @override
  List<Object?> get props => [courseCode, courseName, creditHours, price];
}
