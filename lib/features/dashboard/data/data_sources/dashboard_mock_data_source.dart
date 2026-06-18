import '../models/dashboard_summary_model.dart';
import '../models/registration_model.dart';
import '../models/notice_model.dart';

class DashboardMockDataSource {
  // Mock statistics
  Future<DashboardSummaryModel> getStatistics() async {
    await Future.delayed(const Duration(seconds: 1));

    return const DashboardSummaryModel(
      currentGpa: 0.00,
      enrolledCourses: 1,
      creditHours: 3,
      semester: 'winter',
      year: 2025,
    );
  }

  // Mock registrations
  Future<List<RegistrationModel>> getCurrentRegistrations({
    String? semester,
    int? year,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));

    return [
      const RegistrationModel(
        id: 1,
        courseId: 1,
        courseCode: 'CS301',
        courseName: 'Information Technology',
        creditHours: 3,
        semester: 'Winter',
        year: 2025,
        paymentStatus: 'paid',
        grade: null,
        amount: 1576.50,
      ),
    ];
  }

  // Mock notices
  Future<List<NoticeModel>> getNotices() async {
    await Future.delayed(const Duration(milliseconds: 500));

    return const [
      NoticeModel(
        title: 'Registration Reminder',
        description:
            'Summer semester registration opens December 15th. Plan your courses early.',
        date: 'December 15, 2024',
      ),
      NoticeModel(
        title: 'Academic Calendar',
        description:
            'Winter break: December 20 - January 8. Classes resume January 9th.',
        date: 'November 28, 2024',
      ),
      NoticeModel(
        title: 'Graduation Application',
        description:
            'Applications for May graduation are due February 1st, 2024.',
        date: 'November 15, 2024',
      ),
    ];
  }
}
