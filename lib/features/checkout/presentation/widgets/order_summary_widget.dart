import 'package:flutter/material.dart';

class OrderSummaryWidget extends StatelessWidget {
  final int totalCredits;
  final double pricePerCredit;
  final double totalAmount;

  const OrderSummaryWidget({
    Key? key,
    required this.totalCredits,
    required this.pricePerCredit,
    required this.totalAmount,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.blue.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          _buildRow('Total Credit Hours:', '$totalCredits'),
          const SizedBox(height: 8),
          _buildRow(
            'Price per Credit:',
            '${pricePerCredit.toStringAsFixed(2)} EGP',
          ),
          const Divider(height: 24),
          _buildRow(
            'Total Amount:',
            '${totalAmount.toStringAsFixed(2)} EGP',
            isTotal: true,
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTotal ? 16 : 14,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.w600,
            color: isTotal ? Colors.blue : Colors.black87,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 18 : 14,
            fontWeight: FontWeight.bold,
            color: isTotal ? Colors.blue : Colors.black87,
          ),
        ),
      ],
    );
  }
}
