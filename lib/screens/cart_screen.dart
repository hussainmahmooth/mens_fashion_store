import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../utils/app_constants.dart';
import '../widgets/common_widgets.dart';
import '../widgets/auth_guard.dart';
import 'checkout_screen.dart';

/// MAHMOOTH Cart Screen
/// Implements "Noir Editorial" style with tonal layering and glassmorphism
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const MahmouthAppBar(
        title: 'MY BAG',
        showCartIcon: false,
        showBackButton: true,
      ),
      body: Consumer<CartProvider>(
        builder: (_, cart, __) {
          if (cart.isEmpty) return _buildEmptyCart(context);
          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                  itemCount: cart.items.length,
                  itemBuilder: (_, i) => _CartItemTile(item: cart.items[i]),
                ),
              ),
              _buildOrderSummary(context, cart),
            ],
          );
        },
      ),
    );
  }

  Widget _buildEmptyCart(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 140,
            height: 140,
            decoration: const BoxDecoration(
              color: AppColors.surfaceContainerLow,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.shopping_bag_outlined,
                color: AppColors.primary, size: 64),
          ),
          const SizedBox(height: 32),
          Text('YOUR BAG IS EMPTY', style: AppTextStyles.h2),
          const SizedBox(height: 12),
          Text('CURATE YOUR COLLECTION',
              style: AppTextStyles.labelCaps.copyWith(color: AppColors.textSecondary)),
          const SizedBox(height: 48),
          GoldButton(
            label: 'CONTINUE BROWSING',
            onPressed: () => Navigator.pop(context),
            width: 280,
          ),
        ],
      ),
    );
  }

  Widget _buildOrderSummary(BuildContext context, CartProvider cart) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
      decoration: const BoxDecoration(
        color: AppColors.background,
        // No-Line Rule: No top border
      ),
      child: Column(
        children: [
          _SummaryRow('Subtotal', '\$${cart.subtotal.toStringAsFixed(0)}'),
          const SizedBox(height: 12),
          _SummaryRow(
            'Shipping',
            cart.shippingFee == 0 ? 'COMPLIMENTARY' : '\$${cart.shippingFee.toStringAsFixed(0)}',
            valueColor: cart.shippingFee == 0 ? AppColors.primary : null,
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('TOTAL', style: AppTextStyles.labelCaps),
              Text('\$${cart.total.toStringAsFixed(0)}', style: AppTextStyles.price),
            ],
          ),
          const SizedBox(height: 32),
          GoldButton(
            label: 'PROCEED TO CHECKOUT',
            onPressed: () {
              AuthGuard.requireAuth(context, () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CheckoutScreen()),
                );
              });
            },
          ),
        ],
      ),
    );
  }
}

class _CartItemTile extends StatelessWidget {
  final dynamic item;
  const _CartItemTile({required this.item});

  @override
  Widget build(BuildContext context) {
    final cart = context.read<CartProvider>();
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: AppImage(
              imageUrl: item.product.imageUrl,
              width: 90,
              height: 110,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(item.product.name,
                          style: AppTextStyles.h4, maxLines: 2,
                          overflow: TextOverflow.ellipsis),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded, size: 18, color: AppColors.textSecondary),
                      onPressed: () => cart.removeItem(item.cartItemId),
                    ),
                  ],
                ),
                Text(
                  '${item.selectedSize} | ${item.selectedColor}'.toUpperCase(),
                  style: AppTextStyles.labelCaps.copyWith(fontSize: 10, color: AppColors.textSecondary),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Text(
                      '\$${item.product.price.toStringAsFixed(0)}',
                      style: AppTextStyles.priceSmall,
                    ),
                    const Spacer(),
                    _QtySelector(
                      quantity: item.quantity,
                      onDecrement: () => cart.decrementQuantity(item.cartItemId),
                      onIncrement: () => cart.incrementQuantity(item.cartItemId),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QtySelector extends StatelessWidget {
  final int quantity;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;
  const _QtySelector({required this.quantity, required this.onDecrement, required this.onIncrement});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.remove, size: 14),
            onPressed: onDecrement,
            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            padding: EdgeInsets.zero,
          ),
          Text('$quantity', style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold)),
          IconButton(
            icon: const Icon(Icons.add, size: 14),
            onPressed: onIncrement,
            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            padding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  const _SummaryRow(this.label, this.value, {this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary)),
        Text(
          value,
          style: AppTextStyles.bodyMedium.copyWith(
            color: valueColor ?? AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
