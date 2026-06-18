import 'package:equatable/equatable.dart';
import '../../../courses/data/models/course_model.dart';

class CartModel extends Equatable {
  final List<CourseModel> items;

  const CartModel({this.items = const []});

  int get totalCourses => items.length;

  int get totalCredits =>
      items.fold(0, (sum, course) => sum + course.creditHours);

  double get totalPrice =>
      items.fold(0.0, (sum, course) => sum + course.totalPrice);

  bool contains(int courseId) {
    return items.any((course) => course.id == courseId);
  }

  CartModel copyWith({List<CourseModel>? items}) {
    return CartModel(items: items ?? this.items);
  }

  @override
  List<Object?> get props => [items];
}
