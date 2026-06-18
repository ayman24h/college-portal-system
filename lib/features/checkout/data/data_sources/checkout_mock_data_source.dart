import '../models/payment_response_model.dart';
import '../../../courses/data/models/course_model.dart';
import '../models/receipt_model.dart';

class CheckoutMockDataSource {
  Future<PaymentResponseModel> createPayment({
    required List<int> registrationIds,
    required String method,
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    return PaymentResponseModel(
      paymentId: DateTime.now().millisecondsSinceEpoch,
      status: 'pending',
      amount: 1576.50,
      method: method,
      transactionDate: DateTime.now(),
      registrationIds: registrationIds,
    );
  }

  Future<PaymentResponseModel> processPayment({
    required int paymentId,
    required String cardNumber,
    required String expiryDate,
    required String cvv,
    required String cardholderName,
  }) async {
    await Future.delayed(const Duration(seconds: 2));

    return PaymentResponseModel(
      paymentId: paymentId,
      status: 'paid',
      amount: 1576.50,
      method: 'credit_card',
      transactionDate: DateTime.now(),
      registrationIds: [1, 2, 3],
    );
  }

  Future<void> bulkRegister({
    required List<int> courseIds,
    required String semester,
    required int year,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  ReceiptModel generateReceipt({
    required int paymentId,
    required List<CourseModel> courses,
    required String studentName,
    required String studentId,
  }) {
    final totalCredits = courses.fold(0, (sum, c) => sum + c.creditHours);
    final totalAmount = courses.fold(0.0, (sum, c) => sum + c.totalPrice);

    return ReceiptModel(
      paymentId: paymentId,
      studentId: studentId,
      studentName: studentName,
      semester: 'Winter',
      year: 2025,
      courses: courses
          .map(
            (c) => ReceiptCourse(
              courseCode: c.courseCode,
              courseName: c.courseName,
              creditHours: c.creditHours,
              price: c.totalPrice,
            ),
          )
          .toList(),
      totalCredits: totalCredits,
      pricePerCredit: 525.50,
      totalAmount: totalAmount,
      paymentMethod: 'Credit/Debit Card',
      paymentStatus: 'PAID',
      transactionDate: DateTime.now(),
    );
  }
}
