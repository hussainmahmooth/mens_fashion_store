import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/category_model.dart';
import '../models/product_model.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../widgets/common_widgets.dart';
import '../widgets/product_card.dart';

/// Product listing screen with Editorial alternating grid
class ProductListingScreen extends StatefulWidget {
  final String? initialCategoryId;
  const ProductListingScreen({super.key, this.initialCategoryId});

  @override
  State<ProductListingScreen> createState() => _ProductListingScreenState();
}

class _ProductListingScreenState extends State<ProductListingScreen> {
  String? _selectedCategory;
  final String _sortBy = 'Popular';
  String _searchQuery = '';
  final _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategoryId;
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<Product> get _filteredProducts {
    var list = _selectedCategory != null
        ? MockData.getByCategory(_selectedCategory!)
        : MockData.products;
    if (_searchQuery.isNotEmpty) {
      list = list
          .where((p) =>
              p.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              p.brand.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }
    // Simple sort logic
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredProducts;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: MahmouthAppBar(
        title: _selectedCategory != null
            ? MockData.categories
                .firstWhere((c) => c.id == _selectedCategory,
                    orElse: () => MockData.categories.first)
                .name.toUpperCase()
            : 'COLLECTIONS',
        showBackButton: widget.initialCategoryId != null,
      ),
      body: Column(
        children: [
          // ── Minimalist Search ──────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
            child: TextField(
              controller: _searchCtrl,
              onChanged: (v) => setState(() => _searchQuery = v),
              style: AppTextStyles.bodyLarge,
              decoration: const InputDecoration(
                hintText: 'Search for luxury...',
                prefixIcon: Icon(Icons.search_rounded, size: 20),
              ),
            ),
          ),

          // ── Category Filter (Tonal Chips) ─────────────────────────────
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              children: [
                _CategoryFilterChip(
                  label: 'ALL',
                  selected: _selectedCategory == null,
                  onTap: () => setState(() => _selectedCategory = null),
                ),
                ...MockData.categories.map((c) => _CategoryFilterChip(
                      label: c.name.toUpperCase(),
                      selected: _selectedCategory == c.id,
                      onTap: () => setState(() => _selectedCategory = c.id),
                    )),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // ── Alternating Editorial Grid ─────────────────────────────────
          Expanded(
            child: filtered.isEmpty
                ? _buildEmpty()
                : _buildEditorialGrid(filtered),
          ),
        ],
      ),
    );
  }

  Widget _buildEditorialGrid(List<Product> products) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      itemCount: (products.length / 3).ceil(), // 1 large + 2 small row pattern
      itemBuilder: (_, i) {
        final int baseIdx = i * 3;
        final List<Widget> rowItems = [];

        // 1. Large "Hero" Card (Full Width)
        if (baseIdx < products.length) {
          rowItems.add(
            Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: ProductCard(
                product: products[baseIdx],
                width: double.infinity,
              ),
            ),
          );
        }

        // 2. Row of 2 Detail Cards
        if (baseIdx + 1 < products.length) {
          rowItems.add(
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ProductCard(product: products[baseIdx + 1]),
                ),
                const SizedBox(width: 20),
                if (baseIdx + 2 < products.length)
                  Expanded(
                    child: ProductCard(product: products[baseIdx + 2]),
                  )
                else
                  const Spacer(),
              ],
            ),
          );
          rowItems.add(const SizedBox(height: 24));
        }

        return Column(children: rowItems);
      },
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.search_off_rounded,
              color: AppColors.outline, size: 48),
          const SizedBox(height: 24),
          Text('Nothing found in the Atelier.', style: AppTextStyles.h3),
          const SizedBox(height: 8),
          Text('Try a different keyword.', style: AppTextStyles.bodyMedium),
        ],
      ),
    );
  }
}

class _CategoryFilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _CategoryFilterChip(
      {required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Center(
          child: Text(
            label,
            style: AppTextStyles.labelCaps.copyWith(
              color: selected ? AppColors.surfaceContainerLowest : AppColors.onSurface,
              fontSize: 10,
            ),
          ),
        ),
      ),
    );
  }
}
