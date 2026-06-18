import 'package:equatable/equatable.dart';

class PaymentResponseModel extends Equatable {
  final int paymentId;
  final String status;
  final double amount;
  final String method;
  final DateTime transactionDate;
  final List<int> registrationIds;

  const PaymentResponseModel({
    required this.paymentId,
    required this.status,
    required this.amount,
    required this.method,
    required this.transactionDate,
    required this.registrationIds,
  });

  bool get isPaid => status == 'paid';

  factory PaymentResponseModel.fromJson(Map<String, dynamic> json) {
    return PaymentResponseModel(
      paymentId: json['id'] as int,
      status: json['status'] as String,
      amount: (json['amount'] as num).toDouble(),
      method: json['method'] as String,
      transactionDate: DateTime.parse(json['transactionDate'] as String),
      registrationIds: (json['registrationIds'] as List<dynamic>)
          .map((e) => e as int)
          .toList(),
    );
  }

  @override
  List<Object?> get props => [
    paymentId,
    status,
    amount,
    method,
    transactionDate,
    registrationIds,
  ];
}
