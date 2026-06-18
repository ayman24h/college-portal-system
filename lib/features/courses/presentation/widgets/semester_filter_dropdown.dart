import 'package:flutter/material.dart';

class SemesterFilterDropdown extends StatefulWidget {
  final Function(String?) onChanged;

  const SemesterFilterDropdown({Key? key, required this.onChanged})
    : super(key: key);

  @override
  State<SemesterFilterDropdown> createState() => _SemesterFilterDropdownState();
}

class _SemesterFilterDropdownState extends State<SemesterFilterDropdown> {
  String? _selectedSemester;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: _selectedSemester,
      decoration: InputDecoration(
        labelText: 'All Semesters',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
      ),
      items: const [
        DropdownMenuItem(value: null, child: Text('All Semesters')),
        DropdownMenuItem(value: 'summer', child: Text('Summer')),
        DropdownMenuItem(value: 'winter', child: Text('Winter')),
      ],
      onChanged: (value) {
        setState(() {
          _selectedSemester = value;
        });
        widget.onChanged(value);
      },
    );
  }
}
