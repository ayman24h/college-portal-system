import 'package:flutter/material.dart';
import '../../data/models/registration_model.dart';
import 'registration_card.dart';

class CurrentRegistrationsList extends StatelessWidget {
  final List<RegistrationModel> registrations;

  const CurrentRegistrationsList({Key? key, required this.registrations})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (registrations.isEmpty)
          Container(
            padding: const EdgeInsets.all(32),
            alignment: Alignment.center,
            child: Column(
              children: [
                Icon(Icons.book_outlined, size: 64, color: Colors.grey[300]),
                const SizedBox(height: 16),
                Text(
                  'No courses registered yet',
                  style: TextStyle(color: Colors.grey[600]),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Start by browsing available courses',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          )
        else
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: registrations.length,
            itemBuilder: (context, index) {
              return RegistrationCard(registration: registrations[index]);
            },
          ),
      ],
    );
  }
}
