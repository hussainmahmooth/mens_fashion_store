import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../data/mock_data.dart';

/// Wishlist / Favorites state management
class WishlistProvider extends ChangeNotifier {
  final Set<String> _wishlistIds = {};

  bool isWishlisted(String productId) => _wishlistIds.contains(productId);

  List<Product> get wishlistProducts =>
      MockData.products.where((p) => _wishlistIds.contains(p.id)).toList();

  int get count => _wishlistIds.length;

  void toggle(String productId) {
    if (_wishlistIds.contains(productId)) {
      _wishlistIds.remove(productId);
    } else {
      _wishlistIds.add(productId);
    }
    notifyListeners();
  }
}
