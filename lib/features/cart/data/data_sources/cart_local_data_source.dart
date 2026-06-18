import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../courses/data/models/course_model.dart';

class CartLocalDataSource {
  final SharedPreferences _prefs;
  static const String _cartKey = 'cart_items';

  CartLocalDataSource(this._prefs);

  Future<List<CourseModel>> getCartItems() async {
    final String? cartJson = _prefs.getString(_cartKey);
    if (cartJson == null) return [];

    final List<dynamic> decoded = jsonDecode(cartJson);
    return decoded.map((json) => CourseModel.fromJson(json)).toList();
  }

  Future<void> saveCartItems(List<CourseModel> items) async {
    final encoded = jsonEncode(items.map((item) => item.toJson()).toList());
    await _prefs.setString(_cartKey, encoded);
  }

  Future<void> clearCart() async {
    await _prefs.remove(_cartKey);
  }
}
