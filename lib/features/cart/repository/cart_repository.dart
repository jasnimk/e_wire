import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/cart_item.dart';

class CartRepository {
  static const String _cartKey = 'cart_items';

  Future<Map<int, CartItem>> loadCart() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cartString = prefs.getString(_cartKey);

      if (cartString == null || cartString.isEmpty) {
        return {};
      }

      final Map<String, dynamic> cartJson = jsonDecode(cartString);

      final cartItems = <int, CartItem>{};
      cartJson.forEach((key, value) {
        final cartItem = CartItem.fromJson(value);
        cartItems[cartItem.product.id] = cartItem;
      });

      return cartItems;
    } catch (e) {
      return {};
    }
  }

  Future<void> saveCart(Map<int, CartItem> cartItems) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final cartJson = cartItems.map((key, item) {
        return MapEntry(key.toString(), item.toJson());
      });

      final jsonString = jsonEncode(cartJson);
      await prefs.setString(_cartKey, jsonString);
    } catch (e) {
      // Silent fail
    }
  }

  Future<void> clearCart() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_cartKey);
    } catch (e) {
      // Silent fail
    }
  }
}
