import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ecommerce2/api/product_model.dart';

class CartService {
  static const _cartKey = 'cartItems';

  // Save cart items to SharedPreferences
  Future<void> saveCart(Map<Product, int> cart) async {
    final prefs = await SharedPreferences.getInstance();
    List<Map<String, dynamic>> cartItems = cart.entries.map((entry) {
      return {
        'productId': entry.key.id,
        'quantity': entry.value,
      };
    }).toList();
    await prefs.setString(_cartKey, jsonEncode(cartItems));
  }

  // Load cart items from SharedPreferences
  Future<Map<int, int>> loadCartQuantities() async {
    final prefs = await SharedPreferences.getInstance();
    final cartString = prefs.getString(_cartKey);
    if (cartString == null) {
      return {};
    }
    List<dynamic> cartJson = jsonDecode(cartString);
    Map<int, int> quantities = {};
    for (var item in cartJson) {
      quantities[item['productId']] = item['quantity'];
    }
    return quantities;
  }

  // Clear cart from SharedPreferences
  Future<void> clearCart() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_cartKey);
  }
}