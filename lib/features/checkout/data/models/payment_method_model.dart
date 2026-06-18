import 'package:equatable/equatable.dart';

enum PaymentMethodType { creditCard, debitCard, bankTransfer, cash }

class PaymentMethodModel extends Equatable {
  final PaymentMethodType type;
  final String displayName;
  final String description;
  final String icon;

  const PaymentMethodModel({
    required this.type,
    required this.displayName,
    required this.description,
    required this.icon,
  });

  static List<PaymentMethodModel> getAvailableMethods() {
    return [
      const PaymentMethodModel(
        type: PaymentMethodType.creditCard,
        displayName: 'Credit/Debit Card',
        description: 'Pay securely with your card',
        icon: '💳',
      ),
      const PaymentMethodModel(
        type: PaymentMethodType.cash,
        displayName: 'Cash Payment',
        description: 'Pay at the registrar\'s office',
        icon: '💵',
      ),
      const PaymentMethodModel(
        type: PaymentMethodType.bankTransfer,
        displayName: 'Bank Transfer',
        description: 'Transfer directly from your bank',
        icon: '🏦',
      ),
    ];
  }

  @override
  List<Object?> get props => [type, displayName, description, icon];
}
