import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/cart_repository_impl.dart';
import '../../data/models/cart_model.dart';
import '../../../courses/data/models/course_model.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final CartRepository _repository;

  CartCubit(this._repository) : super(CartInitial());

  Future<void> loadCart() async {
    try {
      final items = await _repository.getCartItems();
      emit(CartLoaded(CartModel(items: items)));
    } catch (e) {
      emit(CartError('Failed to load cart'));
    }
  }

  Future<void> addToCart(CourseModel course) async {
    try {
      await _repository.addToCart(course);
      await loadCart();
    } catch (e) {
      emit(CartError('Failed to add course to cart'));
      await loadCart();
    }
  }

  Future<void> removeFromCart(CourseModel course) async {
    try {
      await _repository.removeFromCart(course);
      await loadCart();
    } catch (e) {
      emit(CartError('Failed to remove course from cart'));
      await loadCart();
    }
  }

  Future<void> clearCart() async {
    try {
      await _repository.clearCart();
      emit(CartLoaded(const CartModel()));
    } catch (e) {
      emit(CartError('Failed to clear cart'));
    }
  }
}
