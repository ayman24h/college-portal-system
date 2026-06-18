import 'package:equatable/equatable.dart';
import 'content_item_model.dart';

class WeekModel extends Equatable {
  final int id;
  final int courseId;
  final int weekNumber;
  final String title;
  final String description;
  final bool isPublished;
  final List<ContentItemModel> content;
  final int completed;
  final int total;

  const WeekModel({
    required this.id,
    required this.courseId,
    required this.weekNumber,
    required this.title,
    required this.description,
    required this.isPublished,
    required this.content,
    required this.completed,
    required this.total,
  });

  bool get isLocked => !isPublished;

  factory WeekModel.fromJson(Map<String, dynamic> json) {
    final weekJson = json['week'] is Map
        ? Map<String, dynamic>.from(json['week'] as Map)
        : <String, dynamic>{};

    final contentJson = json['content'] is List
        ? json['content'] as List
        : <dynamic>[];

    final progressJson = json['progress'] is Map
        ? Map<String, dynamic>.from(json['progress'] as Map)
        : <String, dynamic>{};

    final contentItems =
        contentJson
            .whereType<Map>()
            .map(
              (item) =>
                  ContentItemModel.fromJson(Map<String, dynamic>.from(item)),
            )
            .toList()
          ..sort((a, b) => a.displayOrder.compareTo(b.displayOrder));

    return WeekModel(
      id: _toInt(weekJson['id']),
      courseId: _toInt(weekJson['courseId']),
      weekNumber: _toInt(weekJson['weekNumber']),
      title: weekJson['title']?.toString() ?? '',
      description: weekJson['description']?.toString() ?? '',
      isPublished: _toBool(weekJson['isPublished'], defaultValue: true),
      content: contentItems,
      completed: _toInt(progressJson['completed']),
      total: _toInt(progressJson['total'], defaultValue: contentItems.length),
    );
  }

  static int _toInt(dynamic value, {int defaultValue = 0}) {
    if (value == null) return defaultValue;
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value.toString()) ?? defaultValue;
  }

  static bool _toBool(dynamic value, {bool defaultValue = false}) {
    if (value == null) return defaultValue;
    if (value is bool) return value;
    if (value is num) return value == 1;

    final text = value.toString().toLowerCase();

    if (text == 'true') return true;
    if (text == 'false') return false;

    return defaultValue;
  }

  @override
  List<Object?> get props => [
    id,
    courseId,
    weekNumber,
    title,
    description,
    isPublished,
    content,
    completed,
    total,
  ];
}
