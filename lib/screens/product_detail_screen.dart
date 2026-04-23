import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:provider/provider.dart';
import '../models/product_model.dart';
import '../providers/cart_provider.dart';
import '../providers/wishlist_provider.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../utils/app_constants.dart';
import '../widgets/common_widgets.dart';
import '../widgets/auth_guard.dart';
import 'cart_screen.dart';

/// MAHMOOTH Product Detail Screen
/// Implements "Noir Editorial" style with tonal layering and no-line rule
class ProductDetailScreen extends StatefulWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _currentImage = 0;
  String? _selectedSize;
  String? _selectedColor;
  int _quantity = 1;
  bool _descExpanded = false;

  List<String> get _allImages => [
        widget.product.imageUrl,
        ...widget.product.additionalImages,
      ];

  @override
  void initState() {
    super.initState();
    _selectedSize = widget.product.sizes.first;
    _selectedColor = widget.product.colors.first;
  }

  void _addToCart() {
    AuthGuard.requireAuth(context, () {
      if (_selectedSize == null || _selectedColor == null) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Please select size and color'),
          backgroundColor: AppColors.error,
        ));
        return;
      }
      context.read<CartProvider>().addItem(
            product: widget.product,
            selectedSize: _selectedSize!,
            selectedColor: _selectedColor!,
            quantity: _quantity,
          );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${widget.product.name} added to cart!'),
          backgroundColor: AppColors.surfaceContainerHigh,
          action: SnackBarAction(
            label: 'View Cart',
            textColor: AppColors.primary,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CartScreen()),
            ),
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    return Scaffold(
      backgroundColor: AppColors.background,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLowest.withOpacity(0.4),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.arrow_back_ios_new_rounded,
                color: Colors.white, size: 18),
          ),
        ),
        actions: [
          Consumer<WishlistProvider>(
            builder: (_, wishlist, __) => GestureDetector(
              onTap: () {
                AuthGuard.requireAuth(context, () => wishlist.toggle(product.id));
              },
              child: Container(
                margin: const EdgeInsets.all(8),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest.withOpacity(0.4),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  wishlist.isWishlisted(product.id)
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: wishlist.isWishlisted(product.id)
                      ? AppColors.error
                      : Colors.white,
                  size: 20,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── High-Impact Gallery ────────────────────────────
                  AspectRatio(
                    aspectRatio: 0.85,
                    child: PageView.builder(
                      itemCount: _allImages.length,
                      onPageChanged: (i) => setState(() => _currentImage = i),
                      itemBuilder: (_, i) => AppImage(
                        imageUrl: _allImages[i],
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  // ── Thumbnails & Info ──────────────────────────────
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Thumbnails
                        if (_allImages.length > 1) ...[
                          Row(
                            children: List.generate(
                              _allImages.length,
                              (i) => GestureDetector(
                                onTap: () => setState(() => _currentImage = i),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  margin: const EdgeInsets.only(right: 12),
                                  width: 56,
                                  height: 56,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: _currentImage == i
                                        ? AppColors.primary
                                        : AppColors.surfaceContainerHigh,
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(_currentImage == i ? 2 : 0),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(6),
                                      child: AppImage(
                                        imageUrl: _allImages[i],
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 32),
                        ],

                        // Brand + Badges
                        Row(
                          children: [
                            Text(product.brand.toUpperCase(),
                                style: AppTextStyles.labelCaps
                                    .copyWith(color: AppColors.primary)),
                            const Spacer(),
                            if (product.isNew)
                              const _Badge('NEW', AppColors.primary),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(product.name, style: AppTextStyles.displayMedium),
                        const SizedBox(height: 16),
                        
                        // Price
                        Row(
                          children: [
                            Text('\$${product.price.toStringAsFixed(0)}',
                                style: AppTextStyles.price),
                            if (product.originalPrice != null) ...[
                              const SizedBox(width: 12),
                              Text('\$${product.originalPrice!.toStringAsFixed(0)}',
                                  style: AppTextStyles.priceStrikethrough),
                            ],
                          ],
                        ),
                        
                        const SizedBox(height: 32),
                        // ── Selections (No-Line Rule) ──────────────────
                        Text('SELECT SIZE', style: AppTextStyles.labelCaps),
                        const SizedBox(height: 16),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: product.sizes
                                .map((s) => SizeChip(
                                      size: s,
                                      selected: _selectedSize == s,
                                      onTap: () => setState(() => _selectedSize = s),
                                    ))
                                .toList(),
                          ),
                        ),

                        const SizedBox(height: 32),
                        Text('SELECT COLOR', style: AppTextStyles.labelCaps),
                        const SizedBox(height: 16),
                        Row(
                          children: product.colors.map((c) => ColorCircle(
                                colorName: c,
                                selected: _selectedColor == c,
                                onTap: () => setState(() => _selectedColor = c),
                              )).toList(),
                        ),

                        const SizedBox(height: 40),
                        // ── Details Accordion ──────────────────────────
                        InkWell(
                          onTap: () => setState(() => _descExpanded = !_descExpanded),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              children: [
                                Text('THE ATELIER STORY', style: AppTextStyles.labelCaps),
                                const Spacer(),
                                Icon(
                                  _descExpanded ? Icons.remove : Icons.add,
                                  size: 16, color: AppColors.primary,
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (_descExpanded)
                          Padding(
                            padding: const EdgeInsets.only(top: 16),
                            child: Text(product.description, style: AppTextStyles.bodyMedium),
                          ),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Sticky Actions ──────────────────────────────────────────
          Container(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
            decoration: const BoxDecoration(
              color: AppColors.background,
              // "No-Line Rule": No top border
            ),
            child: Row(
              children: [
                _QuantitySelector(
                  quantity: _quantity,
                  onChanged: (q) => setState(() => _quantity = q),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: GoldButton(
                    label: 'ADD TO BAG',
                    onPressed: _addToCart,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String label;
  final Color color;
  const _Badge(this.label, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(label,
          style: AppTextStyles.labelCaps.copyWith(color: color, fontSize: 9)),
    );
  }
}

class _QuantitySelector extends StatelessWidget {
  final int quantity;
  final ValueChanged<int> onChanged;
  const _QuantitySelector({required this.quantity, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.remove, size: 16),
            onPressed: quantity > 1 ? () => onChanged(quantity - 1) : null,
          ),
          Text('$quantity', style: AppTextStyles.h3),
          IconButton(
            icon: const Icon(Icons.add, size: 16),
            onPressed: () => onChanged(quantity + 1),
          ),
        ],
      ),
    );
  }
}
