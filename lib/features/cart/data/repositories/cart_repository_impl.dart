import '../data_sources/cart_remote_data_source.dart';
import '../data_sources/cart_local_data_source.dart';
import '../../../courses/data/models/course_model.dart';

class CartRepository {
  final CartRemoteDataSource _remoteDataSource;
  final CartLocalDataSource _localDataSource;
  final bool useMockData;

  CartRepository(
    this._remoteDataSource,
    this._localDataSource, {
    this.useMockData = false,
  });

  Future<List<CourseModel>> getCartItems() async {
    try {
      return await _localDataSource.getCartItems();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> addToCart(CourseModel course) async {
    try {
      final items = await _localDataSource.getCartItems();
      if (!items.any((item) => item.id == course.id)) {
        items.add(course);
        await _localDataSource.saveCartItems(items);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> removeFromCart(CourseModel course) async {
    try {
      final items = await _localDataSource.getCartItems();
      items.removeWhere((item) => item.id == course.id);
      await _localDataSource.saveCartItems(items);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> clearCart() async {
    try {
      await _localDataSource.clearCart();
    } catch (e) {
      rethrow;
    }
  }
}
