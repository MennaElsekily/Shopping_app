import 'package:flutter/material.dart';
import '../models/cart_model.dart';
import '../models/product_model.dart';

class CartProvider extends ChangeNotifier {
  final Map<int, Cart> _items = {}; // key: product id

  Map<int, Cart> get items => _items;

  double get totalAmount =>
      _items.values.fold(0, (sum, item) => sum + item.totalPrice);

  // Add product to cart
  void addProduct(Product product, {int quantity = 1}) {
    if (_items.containsKey(product.id)) {
      _items[product.id]!.quantity += quantity;
    } else {
      _items[product.id] = Cart(product: product, quantity: quantity);
    }
    notifyListeners();
  }

  // Remove product completely from cart
  void removeProduct(int productId) {
    _items.remove(productId);
    notifyListeners();
  }

  // Clear the entire cart
  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  // Increase or decrease quantity
  void updateQuantity(int productId, bool increase) {
    if (!_items.containsKey(productId)) return;

    if (increase) {
      _items[productId]!.quantity += 1;
    } else {
      if (_items[productId]!.quantity > 1) {
        _items[productId]!.quantity -= 1;
      } else {
        _items.remove(productId);
      }
    }
    notifyListeners();
  }
}
