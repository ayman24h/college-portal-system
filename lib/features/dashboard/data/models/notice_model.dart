import 'package:equatable/equatable.dart';

class NoticeModel extends Equatable {
  final String title;
  final String description;
  final String? date;

  const NoticeModel({
    required this.title,
    required this.description,
    this.date,
  });

  factory NoticeModel.fromJson(Map<String, dynamic> json) {
    return NoticeModel(
      title: json['title'] as String,
      description: json['description'] as String,
      date: json['date'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {'title': title, 'description': description, 'date': date};
  }

  @override
  List<Object?> get props => [title, description, date];
}
