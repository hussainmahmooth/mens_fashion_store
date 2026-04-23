import 'package:flutter/material.dart';
import '../widgets/common_widgets.dart';
import 'package:provider/provider.dart';
import '../models/product_model.dart';
import '../providers/wishlist_provider.dart';
import '../providers/cart_provider.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../utils/app_constants.dart';
import '../screens/product_detail_screen.dart';
import '../widgets/auth_guard.dart';

/// Reusable product card with Tonal Layering and No-Line design
/// Follows the "High-Quality Cards" spec from the Noir Editorial
class ProductCard extends StatelessWidget {
  final Product product;
  final double? width;

  const ProductCard({super.key, required this.product, this.width});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ProductDetailScreen(product: product),
        ),
      ),
      child: Container(
        width: width ?? AppConstants.productCardWidth,
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow, // "Tonal Layering"
          borderRadius: BorderRadius.circular(12), // "md"
          // "Ambient Shadows" handled by the container stacking effect
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Product Image (80% weight) ──────────────────────────────────
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
              child: Stack(
                children: [
                  AspectRatio(
                    aspectRatio: 0.85,
                    child: AppImage(
                      imageUrl: product.imageUrl,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  // Badges
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (product.isNew) _badge('NEW', AppColors.primary),
                        if (product.isBestSeller)
                          _badge('BEST SELLER', AppColors.info),
                        if (product.discountPercentage != null)
                          _badge(
                            '-${product.discountPercentage!.toInt()}%',
                            AppColors.error,
                          ),
                      ],
                    ),
                  ),
                  // Wishlist button
                  Positioned(
                    top: 8,
                    right: 8,
                    child: _WishlistButton(productId: product.id),
                  ),
                ],
              ),
            ),
            // ── Product Info ───────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.brand.toUpperCase(),
                    style: AppTextStyles.labelCaps
                        .copyWith(color: AppColors.primary, fontSize: 9),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product.name,
                    style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.onSurface, 
                        fontWeight: FontWeight.w500,
                        height: 1.2),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  // Price
                  Row(
                    children: [
                      Text(
                        '\$${product.price.toStringAsFixed(0)}',
                        style: AppTextStyles.priceSmall,
                      ),
                      if (product.originalPrice != null) ...[
                        const SizedBox(width: 8),
                        Text(
                          '\$${product.originalPrice!.toStringAsFixed(0)}',
                          style: AppTextStyles.priceStrikethrough
                              .copyWith(fontSize: 12),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _badge(String text, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(4),
        // "No-Line Rule": Removed the border
      ),
      child: Text(
        text,
        style: AppTextStyles.labelCaps.copyWith(
          color: color,
          fontSize: 8,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

/// Horizontal compact product card for editorial lists
class ProductCardHorizontal extends StatelessWidget {
  final Product product;

  const ProductCardHorizontal({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ProductDetailScreen(product: product),
        ),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: AppImage(
                imageUrl: product.imageUrl,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.brand.toUpperCase(),
                      style: AppTextStyles.labelCaps
                          .copyWith(color: AppColors.primary, fontSize: 9)),
                  const SizedBox(height: 4),
                  Text(product.name,
                      style: AppTextStyles.h4.copyWith(fontSize: 15), 
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text('\$${product.price.toStringAsFixed(0)}',
                          style: AppTextStyles.priceSmall),
                      if (product.originalPrice != null) ...[
                        const SizedBox(width: 8),
                        Text('\$${product.originalPrice!.toStringAsFixed(0)}',
                            style: AppTextStyles.priceStrikethrough),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            Consumer<CartProvider>(
              builder: (_, cart, __) => IconButton(
                icon: const Icon(Icons.add_circle_outline_rounded,
                    color: AppColors.primary, size: 28),
                onPressed: () {
                  AuthGuard.requireAuth(context, () {
                    cart.addItem(
                      product: product,
                      selectedSize: product.sizes.first,
                      selectedColor: product.colors.first,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${product.name} added to cart'),
                        backgroundColor: AppColors.surfaceContainerHigh,
                      ),
                    );
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WishlistButton extends StatelessWidget {
  final String productId;
  const _WishlistButton({required this.productId});

  @override
  Widget build(BuildContext context) {
    return Consumer<WishlistProvider>(
      builder: (_, wishlist, __) {
        final wishlisted = wishlist.isWishlisted(productId);
        return GestureDetector(
          onTap: () {
            AuthGuard.requireAuth(context, () => wishlist.toggle(productId));
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: wishlisted
                  ? AppColors.error.withOpacity(0.9)
                  : AppColors.surfaceContainerLowest.withOpacity(0.4),
              shape: BoxShape.circle,
            ),
            child: Icon(
              wishlisted ? Icons.favorite : Icons.favorite_border,
              color: Colors.white,
              size: 16,
            ),
          ),
        );
      },
    );
  }
}
