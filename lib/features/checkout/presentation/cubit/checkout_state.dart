import 'package:equatable/equatable.dart';
import '../../../courses/data/models/course_model.dart';
import '../../data/models/payment_method_model.dart';
import '../../data/models/payment_response_model.dart';
import '../../data/models/receipt_model.dart';

abstract class CheckoutState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CheckoutInitial extends CheckoutState {}

class CheckoutReview extends CheckoutState {
  final List<CourseModel> courses;

  CheckoutReview(this.courses);

  @override
  List<Object?> get props => [courses];
}

class CheckoutPaymentSelection extends CheckoutState {
  final List<CourseModel> courses;
  final PaymentMethodModel? selectedMethod;

  CheckoutPaymentSelection(this.courses, {this.selectedMethod});

  @override
  List<Object?> get props => [courses, selectedMethod];
}

class CheckoutProcessing extends CheckoutState {}

class CheckoutSuccess extends CheckoutState {
  final PaymentResponseModel payment;
  final ReceiptModel receipt;

  CheckoutSuccess({required this.payment, required this.receipt});

  @override
  List<Object?> get props => [payment, receipt];
}

class CheckoutError extends CheckoutState {
  final String message;

  CheckoutError(this.message);

  @override
  List<Object?> get props => [message];
}
