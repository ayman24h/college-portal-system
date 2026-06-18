import 'package:equatable/equatable.dart';

// الـ API بيبعت pricePerCredit كـ String "500.00" مش كـ num
// الـ helper دي بتتعامل مع String / int / double / null بأمان
double _toDouble(dynamic value) {
  if (value == null) return 0.0;
  if (value is double) return value;
  if (value is int) return value.toDouble();
  if (value is String) return double.tryParse(value) ?? 0.0;
  return 0.0;
}

class CourseModel extends Equatable {
  final int id;
  final String courseCode;
  final String courseName;
  final String description;
  final int creditHours;
  final double pricePerCredit;
  final String semester;
  final bool isActive;
  final List<int> prerequisiteIds;

  const CourseModel({
    required this.id,
    required this.courseCode,
    required this.courseName,
    required this.description,
    required this.creditHours,
    required this.pricePerCredit,
    required this.semester,
    this.isActive = true,
    this.prerequisiteIds = const [],
  });

  double get totalPrice => creditHours * pricePerCredit;

  String get semesterDisplay {
    return semester.toLowerCase() == 'summer' ? 'Summer' : 'Winter';
  }

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    return CourseModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      courseCode: json['courseCode']?.toString() ?? '',
      courseName: json['courseName']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      creditHours: (json['creditHours'] as num?)?.toInt() ?? 0,
      // FIX: pricePerCredit بييجي كـ String "500.00" من الـ API — مش num
      pricePerCredit: _toDouble(json['pricePerCredit']),
      semester: json['semester']?.toString() ?? '',
      isActive: json['isActive'] as bool? ?? true,

      // يدعم الشكل القديم والجديد من الـ API
      prerequisiteIds:
          (json['prerequisiteIds'] as List<dynamic>?)
              ?.map((e) => e as int)
              .toList() ??
          (json['prerequisites'] as List<dynamic>?)
              ?.map((e) {
                if (e is int) return e;

                if (e is Map<String, dynamic>) {
                  return e['id'] as int? ?? 0;
                }

                return 0;
              })
              .where((id) => id != 0)
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'courseCode': courseCode,
      'courseName': courseName,
      'description': description,
      'creditHours': creditHours,
      'pricePerCredit': pricePerCredit,
      'semester': semester,
      'isActive': isActive,
      'prerequisiteIds': prerequisiteIds,
    };
  }

  CourseModel copyWith({
    int? id,
    String? courseCode,
    String? courseName,
    String? description,
    int? creditHours,
    double? pricePerCredit,
    String? semester,
    bool? isActive,
    List<int>? prerequisiteIds,
  }) {
    return CourseModel(
      id: id ?? this.id,
      courseCode: courseCode ?? this.courseCode,
      courseName: courseName ?? this.courseName,
      description: description ?? this.description,
      creditHours: creditHours ?? this.creditHours,
      pricePerCredit: pricePerCredit ?? this.pricePerCredit,
      semester: semester ?? this.semester,
      isActive: isActive ?? this.isActive,
      prerequisiteIds: prerequisiteIds ?? this.prerequisiteIds,
    );
  }

  @override
  List<Object?> get props => [
    id,
    courseCode,
    courseName,
    description,
    creditHours,
    pricePerCredit,
    semester,
    isActive,
    prerequisiteIds,
  ];
}
