import 'package:flutter/material.dart';
import '../models/cart_item_model.dart';
import '../models/product_model.dart';

/// Cart state management using Provider
class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal =>
      _items.fold(0.0, (sum, item) => sum + item.totalPrice);

  double get shippingFee => subtotal >= 200 ? 0.0 : 15.0;

  double get tax => subtotal * 0.08;

  double get total => subtotal + shippingFee + tax;

  bool get isEmpty => _items.isEmpty;

  /// Add product to cart; merges if same product+size+color
  void addItem({
    required Product product,
    required String selectedSize,
    required String selectedColor,
    int quantity = 1,
  }) {
    final key = '${product.id}_${selectedSize}_$selectedColor';
    final existingIndex = _items.indexWhere((i) => i.uniqueKey == key);

    if (existingIndex >= 0) {
      _items[existingIndex].quantity += quantity;
    } else {
      _items.add(CartItem(
        cartItemId: DateTime.now().millisecondsSinceEpoch.toString(),
        product: product,
        selectedSize: selectedSize,
        selectedColor: selectedColor,
        quantity: quantity,
      ));
    }
    notifyListeners();
  }

  void removeItem(String cartItemId) {
    _items.removeWhere((i) => i.cartItemId == cartItemId);
    notifyListeners();
  }

  void incrementQuantity(String cartItemId) {
    final idx = _items.indexWhere((i) => i.cartItemId == cartItemId);
    if (idx >= 0) {
      _items[idx].quantity++;
      notifyListeners();
    }
  }

  void decrementQuantity(String cartItemId) {
    final idx = _items.indexWhere((i) => i.cartItemId == cartItemId);
    if (idx >= 0) {
      if (_items[idx].quantity > 1) {
        _items[idx].quantity--;
      } else {
        _items.removeAt(idx);
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  bool isInCart(String productId) =>
      _items.any((i) => i.product.id == productId);
}
