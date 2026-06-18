import 'package:flutter/material.dart';
import '../../data/models/receipt_model.dart';

class ReceiptDownloadButton extends StatelessWidget {
  final ReceiptModel receipt;

  const ReceiptDownloadButton({Key? key, required this.receipt})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton.icon(
        onPressed: () {
          _showReceiptDialog(context);
        },
        icon: const Icon(Icons.download),
        label: const Text(
          'Download Registration Receipt (PDF)',
          style: TextStyle(fontSize: 14),
        ),
        style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
      ),
    );
  }

  void _showReceiptDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Receipt Preview'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: [
                    const Text(
                      'Course Registration Receipt',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${receipt.transactionDate.day}/${receipt.transactionDate.month}/${receipt.transactionDate.year}',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ),
              const Divider(height: 24),
              _buildRow('Semester:', '${receipt.semester} ${receipt.year}'),
              _buildRow('Student:', receipt.studentName),
              _buildRow('Student ID:', receipt.studentId),
              const Divider(height: 24),
              const Text(
                'Registered Courses',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              ...receipt.courses.map(
                (course) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Text(
                        course.courseCode,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 8),
                      Expanded(child: Text(course.courseName)),
                      Text('${course.creditHours} Credits'),
                    ],
                  ),
                ),
              ),
              const Divider(height: 24),
              _buildRow('Total Credit Hours:', '${receipt.totalCredits}'),
              _buildRow(
                'Price per Credit:',
                '${receipt.pricePerCredit.toStringAsFixed(2)} EGP',
              ),
              const Divider(height: 16),
              _buildRow(
                'Total Amount:',
                '${receipt.totalAmount.toStringAsFixed(2)} EGP',
                isBold: true,
              ),
              const Divider(height: 24),
              const Text(
                'Payment Information',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              _buildRow('Payment Method:', receipt.paymentMethod),
              _buildRow(
                'Amount Paid:',
                '${receipt.totalAmount.toStringAsFixed(2)} EGP',
              ),
              _buildRow('Payment Status:', receipt.paymentStatus),
              _buildRow(
                'Transaction Date:',
                '${receipt.transactionDate.day}/${receipt.transactionDate.month}/${receipt.transactionDate.year} at ${receipt.transactionDate.hour}:${receipt.transactionDate.minute.toString().padLeft(2, '0')} AM',
              ),
              const SizedBox(height: 16),
              const Center(
                child: Text(
                  'This is an official registration receipt.',
                  style: TextStyle(fontSize: 10, fontStyle: FontStyle.italic),
                ),
              ),
              const Center(
                child: Text(
                  'For questions, please contact the registrar\'s office.',
                  style: TextStyle(fontSize: 10, fontStyle: FontStyle.italic),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Receipt download started (Mock)'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            icon: const Icon(Icons.download, size: 18),
            label: const Text('Download'),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
