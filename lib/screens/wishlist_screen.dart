import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/wishlist_provider.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../utils/app_constants.dart';
import '../widgets/common_widgets.dart';
import '../widgets/product_card.dart';

/// MAHMOOTH Wishlist Screen
/// Implements "Noir Editorial" style with premium typography and tonal empty states
class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const MahmouthAppBar(
        title: 'MY WISHLIST',
        showCartIcon: true,
        showBackButton: true,
      ),
      body: Consumer<WishlistProvider>(
        builder: (_, wishlist, __) {
          final products = wishlist.wishlistProducts;
          if (products.isEmpty) return _buildEmptyWishlist(context);
          
          return GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.62,
              crossAxisSpacing: 20,
              mainAxisSpacing: 24,
            ),
            itemCount: products.length,
            itemBuilder: (context, index) {
              return ProductCard(product: products[index]);
            },
          );
        },
      ),
    );
  }

  Widget _buildEmptyWishlist(BuildContext context) {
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
            child: const Icon(Icons.favorite_border_rounded,
                color: AppColors.primary, size: 64),
          ),
          const SizedBox(height: 32),
          Text('WISHLIST IS EMPTY', style: AppTextStyles.h2),
          const SizedBox(height: 12),
          Text('SAVE PIECES FOR YOUR NEXT CURATION',
              style: AppTextStyles.labelCaps.copyWith(color: AppColors.textSecondary)),
          const SizedBox(height: 48),
          GoldButton(
            label: 'BROWSE COLLECTIONS',
            onPressed: () => Navigator.pop(context),
            width: 280,
          ),
        ],
      ),
    );
  }
}
