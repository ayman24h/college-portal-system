import 'package:equatable/equatable.dart';
import '../../data/models/cart_model.dart';

abstract class CartState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final CartModel cart;

  CartLoaded(this.cart);

  List<dynamic> get items => cart.items;
  int get totalCourses => cart.totalCourses;
  int get totalCredits => cart.totalCredits;
  double get totalPrice => cart.totalPrice;

  @override
  List<Object?> get props => [cart];
}

class CartError extends CartState {
  final String message;

  CartError(this.message);

  @override
  List<Object?> get props => [message];
}
