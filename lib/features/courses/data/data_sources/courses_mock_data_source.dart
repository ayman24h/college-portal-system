import '../models/course_model.dart';

class CoursesMockDataSource {
  final List<CourseModel> _mockCourses = [
    const CourseModel(
      id: 1,
      courseCode: 'CS301',
      courseName: 'Information Technology',
      description: 'Introduction to IT concepts and applications',
      creditHours: 3,
      pricePerCredit: 525.50,
      semester: 'winter',
      isActive: true,
    ),
    const CourseModel(
      id: 2,
      courseCode: 'CS302',
      courseName: 'Data Structures',
      description: 'Advanced data structures and algorithms',
      creditHours: 4,
      pricePerCredit: 525.50,
      semester: 'winter',
      isActive: true,
    ),
    const CourseModel(
      id: 3,
      courseCode: 'CS303',
      courseName: 'Database Systems',
      description: 'Relational database design and SQL',
      creditHours: 3,
      pricePerCredit: 525.50,
      semester: 'winter',
      isActive: true,
    ),
    const CourseModel(
      id: 4,
      courseCode: 'CS304',
      courseName: 'Web Development',
      description: 'Modern web technologies and frameworks',
      creditHours: 3,
      pricePerCredit: 525.50,
      semester: 'summer',
      isActive: true,
    ),
    const CourseModel(
      id: 5,
      courseCode: 'CS305',
      courseName: 'Mobile Development',
      description: 'iOS and Android app development',
      creditHours: 4,
      pricePerCredit: 525.50,
      semester: 'summer',
      isActive: true,
    ),
  ];

  Future<List<CourseModel>> getCourses({
    String? semester,
    String? search,
    int? creditHours,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));

    var courses = List<CourseModel>.from(_mockCourses);

    if (semester != null && semester.isNotEmpty) {
      courses = courses
          .where((c) => c.semester == semester.toLowerCase())
          .toList();
    }

    if (search != null && search.isNotEmpty) {
      final searchLower = search.toLowerCase();
      courses = courses.where((c) {
        return c.courseCode.toLowerCase().contains(searchLower) ||
            c.courseName.toLowerCase().contains(searchLower) ||
            c.description.toLowerCase().contains(searchLower);
      }).toList();
    }

    if (creditHours != null) {
      courses = courses.where((c) => c.creditHours == creditHours).toList();
    }

    return courses;
  }

  Future<CourseModel> getCourseById(int id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _mockCourses.firstWhere((c) => c.id == id);
  }

  Future<bool> checkPrerequisites(int courseId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return true;
  }
}
