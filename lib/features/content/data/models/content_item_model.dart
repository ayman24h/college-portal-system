import 'package:equatable/equatable.dart';

class ContentItemModel extends Equatable {
  final int id;
  final int weekId;
  final String title;
  final String contentType;
  final String? externalUrl;
  final String? fileUrl;
  final String? textContent;
  final String? description;
  final int displayOrder;
  final bool isCompleted;
  final String? completedAt;

  const ContentItemModel({
    required this.id,
    required this.weekId,
    required this.title,
    required this.contentType,
    this.externalUrl,
    this.fileUrl,
    this.textContent,
    this.description,
    required this.displayOrder,
    required this.isCompleted,
    this.completedAt,
  });

  factory ContentItemModel.fromJson(Map<String, dynamic> json) {
    print('🟩 [ContentItemModel.fromJson] START');
    print('🟩 [ContentItemModel.fromJson] raw json = $json');

    final model = ContentItemModel(
      id: _toInt(json['id']),
      weekId: _toInt(json['weekId']),
      title: json['title']?.toString() ?? '',
      contentType: json['contentType']?.toString() ?? 'text',
      externalUrl: _nullableString(json['externalUrl']),
      fileUrl: _nullableString(json['fileUrl']),
      textContent: _nullableString(json['textContent']),
      description: _nullableString(json['description']),
      displayOrder: _toInt(json['displayOrder']),
      isCompleted: _toBool(json['isCompleted']),
      completedAt: _nullableString(json['completedAt']),
    );

    print(
      '✅ [ContentItemModel.fromJson] MODEL CREATED => '
      'id=${model.id}, '
      'weekId=${model.weekId}, '
      'title=${model.title}, '
      'type=${model.contentType}, '
      'externalUrl=${model.externalUrl}, '
      'fileUrl=${model.fileUrl}, '
      'description=${model.description}, '
      'order=${model.displayOrder}, '
      'isCompleted=${model.isCompleted}',
    );

    print('🟩 [ContentItemModel.fromJson] END');

    return model;
  }

  static int _toInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value.toString()) ?? 0;
  }

  static bool _toBool(dynamic value) {
    if (value == null) return false;
    if (value is bool) return value;
    if (value is num) return value == 1;
    return value.toString().toLowerCase() == 'true';
  }

  static String? _nullableString(dynamic value) {
    if (value == null) return null;
    final text = value.toString();
    return text.isEmpty ? null : text;
  }

  @override
  List<Object?> get props => [
        id,
        weekId,
        title,
        contentType,
        externalUrl,
        fileUrl,
        textContent,
        description,
        displayOrder,
        isCompleted,
        completedAt,
      ];
}