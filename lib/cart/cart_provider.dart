import 'package:flutter/foundation.dart';
import 'package:ecommerce2/api/product_model.dart';
import 'package:ecommerce2/cart/cart_service.dart';

class CartProvider with ChangeNotifier {
  Map<Product, int> _items = {};
  final CartService _cartService = CartService();

  Map<Product, int> get items => _items;

  int get itemCount => _items.length;

  double get totalPrice {
    var total = 0.0;
    _items.forEach((product, quantity) {
      total += product.price * quantity;
    });
    return total;
  }

  void addToCart(Product product) {
    if (_items.containsKey(product)) {
      _items.update(product, (existingValue) => existingValue + 1);
    } else {
      _items[product] = 1;
    }
    _cartService.saveCart(_items);
    notifyListeners();
  }

  void loadCart(List<Product> allProducts) async {
    final quantities = await _cartService.loadCartQuantities();
    _items = {};
    quantities.forEach((productId, quantity) {
      try {
        final product = allProducts.firstWhere((p) => p.id == productId);
        _items[product] = quantity;
      } catch (e) {
        // Product might not exist anymore in the API
        print("Product with ID $productId not found.");
      }
    });
    notifyListeners();
  }

  Future<void> clearCart() async {
    _items = {};
    _cartService.clearCart();
    notifyListeners();
  }
}