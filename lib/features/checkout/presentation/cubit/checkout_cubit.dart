import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/checkout_repository_impl.dart';
import '../../data/models/payment_response_model.dart';
import '../../../courses/data/models/course_model.dart';
import '../../data/models/payment_method_model.dart';
import '../../../../core/errors/exceptions.dart';
import 'checkout_state.dart';

class CheckoutCubit extends Cubit<CheckoutState> {
  final CheckoutRepository _repository;

  CheckoutCubit(this._repository) : super(CheckoutInitial());

  void startReview(List<CourseModel> courses) {
    emit(CheckoutReview(courses));
  }

  void proceedToPayment(List<CourseModel> courses) {
    emit(CheckoutPaymentSelection(courses));
  }

  void selectPaymentMethod(
    List<CourseModel> courses,
    PaymentMethodModel method,
  ) {
    emit(CheckoutPaymentSelection(courses, selectedMethod: method));
  }

  Future<void> processPayment({
    required List<CourseModel> courses,
    required PaymentMethodModel method,
    required String studentName,
    required String studentId,
    String? cardNumber,
    String? expiryDate,
    String? cvv,
    String? cardholderName,
  }) async {
    emit(CheckoutProcessing());

    try {
      final courseIds = courses.map((c) => c.id).toList();

      await _repository.bulkRegister(
        courseIds: courseIds,
        semester: 'winter',
        year: 2025,
      );

      final registrationIds = List.generate(courses.length, (i) => i + 1);

      final paymentResponse = await _repository.createPayment(
        registrationIds: registrationIds,
        method: _getMethodString(method.type),
      );

      PaymentResponseModel finalPayment;

      if (method.type == PaymentMethodType.creditCard) {
        finalPayment = await _repository.processPayment(
          paymentId: paymentResponse.paymentId,
          cardNumber: cardNumber ?? '4111111111111111',
          expiryDate: expiryDate ?? '12/25',
          cvv: cvv ?? '123',
          cardholderName: cardholderName ?? 'John Doe',
        );
      } else {
        finalPayment = paymentResponse;
      }

      final receipt = _repository.generateReceipt(
        paymentId: finalPayment.paymentId,
        courses: courses,
        studentName: studentName,
        studentId: studentId,
      );

      emit(CheckoutSuccess(payment: finalPayment, receipt: receipt));
    } on NetworkException catch (e) {
      emit(CheckoutError('No internet connection'));
    } catch (e) {
      emit(CheckoutError('Payment failed. Please try again.'));
    }
  }

  String _getMethodString(PaymentMethodType type) {
    switch (type) {
      case PaymentMethodType.creditCard:
        return 'credit_card';
      case PaymentMethodType.debitCard:
        return 'debit_card';
      case PaymentMethodType.bankTransfer:
        return 'bank_transfer';
      case PaymentMethodType.cash:
        return 'cash';
    }
  }
}
