import '../data_sources/checkout_remote_data_source.dart';
import '../data_sources/checkout_mock_data_source.dart';
import '../models/payment_response_model.dart';
import '../models/receipt_model.dart';
import '../../../courses/data/models/course_model.dart';

class CheckoutRepository {
  final CheckoutRemoteDataSource _remoteDataSource;
  final CheckoutMockDataSource _mockDataSource;
  final bool useMockData;

  CheckoutRepository(
    this._remoteDataSource,
    this._mockDataSource, {
    this.useMockData = false,
  });

  Future<PaymentResponseModel> createPayment({
    required List<int> registrationIds,
    required String method,
  }) async {
    try {
      return useMockData
          ? await _mockDataSource.createPayment(
              registrationIds: registrationIds,
              method: method,
            )
          : await _remoteDataSource.createPayment(
              registrationIds: registrationIds,
              method: method,
            );
    } catch (e) {
      rethrow;
    }
  }

  Future<PaymentResponseModel> processPayment({
    required int paymentId,
    required String cardNumber,
    required String expiryDate,
    required String cvv,
    required String cardholderName,
  }) async {
    try {
      return useMockData
          ? await _mockDataSource.processPayment(
              paymentId: paymentId,
              cardNumber: cardNumber,
              expiryDate: expiryDate,
              cvv: cvv,
              cardholderName: cardholderName,
            )
          : await _remoteDataSource.processPayment(
              paymentId: paymentId,
              cardNumber: cardNumber,
              expiryDate: expiryDate,
              cvv: cvv,
              cardholderName: cardholderName,
            );
    } catch (e) {
      rethrow;
    }
  }

  Future<void> bulkRegister({
    required List<int> courseIds,
    required String semester,
    required int year,
  }) async {
    try {
      if (useMockData) {
        await _mockDataSource.bulkRegister(
          courseIds: courseIds,
          semester: semester,
          year: year,
        );
      } else {
        await _remoteDataSource.bulkRegister(
          courseIds: courseIds,
          semester: semester,
          year: year,
        );
      }
    } catch (e) {
      rethrow;
    }
  }

  ReceiptModel generateReceipt({
    required int paymentId,
    required List<CourseModel> courses,
    required String studentName,
    required String studentId,
  }) {
    return _mockDataSource.generateReceipt(
      paymentId: paymentId,
      courses: courses,
      studentName: studentName,
      studentId: studentId,
    );
  }
}
