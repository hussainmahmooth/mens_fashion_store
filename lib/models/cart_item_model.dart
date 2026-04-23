import 'product_model.dart';

/// Cart item model — wraps a product with selected size/color/quantity
class CartItem {
  final String cartItemId;
  final Product product;
  final String selectedSize;
  final String selectedColor;
  int quantity;

  CartItem({
    required this.cartItemId,
    required this.product,
    required this.selectedSize,
    required this.selectedColor,
    this.quantity = 1,
  });

  /// Total price for this line item
  double get totalPrice => product.price * quantity;

  /// Unique key combining product + size + color
  String get uniqueKey => '${product.id}_${selectedSize}_$selectedColor';

  Map<String, dynamic> toMap() {
    return {
      'cartItemId': cartItemId,
      'productId': product.id,
      'selectedSize': selectedSize,
      'selectedColor': selectedColor,
      'quantity': quantity,
    };
  }

  CartItem copyWith({
    String? cartItemId,
    Product? product,
    String? selectedSize,
    String? selectedColor,
    int? quantity,
  }) {
    return CartItem(
      cartItemId: cartItemId ?? this.cartItemId,
      product: product ?? this.product,
      selectedSize: selectedSize ?? this.selectedSize,
      selectedColor: selectedColor ?? this.selectedColor,
      quantity: quantity ?? this.quantity,
    );
  }
}
