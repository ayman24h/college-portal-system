class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'http://192.168.0.164:8081/api';

  // Auth endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String profile = '/auth/profile';
  static const String logout = '/auth/logout';

  // Students endpoints
  static const String studentsMeStatistics = '/students/me/statistics';

  // Courses endpoints
  static const String courses = '/courses';
  static String courseById(int id) => '/courses/$id';
  static String coursePrerequisitesCheck(int id) =>
      '/courses/$id/prerequisites/check';
  static String courseContent(int courseId) => '/courses/$courseId/content';

  // Registrations endpoints
  static const String registrations = '/registrations';
  static const String registrationsMe = '/registrations/me';
  static const String registrationsBulk = '/registrations/bulk';
  static const String registrationsMeSummary = '/registrations/me/summary';
  static String registrationDrop(int id) => '/registrations/$id';

  // Payments endpoints
  static const String payments = '/payments';
  static String paymentProcess(int id) => '/payments/$id/process';

  // Videos endpoints
  static String videoStream(int videoId) => '/videos/$videoId/stream';
}
