import 'package:flutter/material.dart';
import '../widgets/responsive.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../data/mock_data.dart';
import '../models/category_model.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../utils/app_constants.dart';
import '../widgets/common_widgets.dart';
import '../widgets/product_card.dart';
import 'product_listing_screen.dart';

/// MAHMOOTH Home Screen
/// Implements "Organic Asymmetry" and "The Breath" editorial principles
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _bannerCtrl = PageController();

  @override
  void dispose() {
    _bannerCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const MahmouthAppBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildBannerCarousel(),
            const SizedBox(height: 32),
            _buildCategories(),
            const SizedBox(height: 40),
            _buildAsymmetricSection('Featured', MockData.featuredProducts),
            const SizedBox(height: 40),
            _buildProductSection('New Arrivals', MockData.newArrivals),
            const SizedBox(height: 40),
            _buildPromoBanner(),
            const SizedBox(height: 40),
            _buildProductSection('Best Sellers', MockData.bestSellers),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  Widget _buildBannerCarousel() {
    return Column(
      children: [
        SizedBox(
          height: Responsive.isMobile(context) ? 260 : 400,
          child: PageView.builder(
            controller: _bannerCtrl,
            itemCount: MockData.banners.length,
            itemBuilder: (_, i) => _BannerCard(banner: MockData.banners[i]),
          ),
        ),
        const SizedBox(height: 16),
        SmoothPageIndicator(
          controller: _bannerCtrl,
          count: MockData.banners.length,
          effect: const ExpandingDotsEffect(
            dotHeight: 4,
            dotWidth: 8,
            activeDotColor: AppColors.primary,
            dotColor: AppColors.surfaceContainerHigh,
          ),
        ),
      ],
    );
  }

  Widget _buildCategories() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text('Collections', style: AppTextStyles.h2),
        ),
        const SizedBox(height: 20),
        SizedBox(
          height: 110,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            itemCount: MockData.categories.length,
            itemBuilder: (_, i) => _CategoryChip(category: MockData.categories[i]),
          ),
        ),
      ],
    );
  }

  /// Asymmetric section with large overlap
  Widget _buildAsymmetricSection(String title, List products) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 40, bottom: 20),
          child: Text(title, style: AppTextStyles.displayMedium),
        ),
        SizedBox(
          height: 320,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            itemCount: products.length,
            itemBuilder: (_, i) {
              // Asymmetric scale/margin
              final bool isEven = i % 2 == 0;
              return Padding(
                padding: EdgeInsets.only(
                  right: 20, 
                  top: isEven ? 0 : 30, 
                  bottom: isEven ? 30 : 0
                ),
                child: ProductCard(product: products[i], width: 200),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildProductSection(String title, List products) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: SectionHeader(
            title: title,
            onSeeAll: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const ProductListingScreen())),
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          height: 280,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            itemCount: products.length,
            itemBuilder: (_, i) => Padding(
              padding: const EdgeInsets.only(right: 16),
              child: ProductCard(product: products[i], width: 170),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPromoBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        height: 180,
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            Positioned(
              right: -20,
              bottom: -20,
              child: Icon(Icons.auto_awesome_rounded, 
                  size: 150, color: AppColors.primary.withOpacity(0.05)),
            ),
            Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('SEASONAL OFFERS', style: AppTextStyles.labelCaps.copyWith(color: AppColors.primary)),
                  const SizedBox(height: 8),
                  Text('Curated for the\nModern Atelier', style: AppTextStyles.h2),
                  const SizedBox(height: 16),
                  Text('Explore →', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BannerCard extends StatelessWidget {
  final Map<String, String> banner;
  const _BannerCard({required this.banner});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(20),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          fit: StackFit.expand,
          children: [
            AppImage(
              imageUrl: banner['image']!,
              fit: BoxFit.cover,
            ),
            const DecoratedBox(
                decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Color(0xAA131313), Color(0xFF131313)],
              ),
            )),
            Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(banner['title']!,
                      style: AppTextStyles.displayMedium.copyWith(color: Colors.white)),
                  const SizedBox(height: 8),
                  Text(banner['subtitle']!,
                      style: AppTextStyles.bodyMedium
                          .copyWith(color: AppColors.onSurfaceVariant)),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Text(banner['cta']!,
                        style: AppTextStyles.buttonMedium.copyWith(fontSize: 12)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final Category category;
  const _CategoryChip({required this.category});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ProductListingScreen(initialCategoryId: category.id),
        ),
      ),
      child: Container(
        width: 80,
        margin: const EdgeInsets.only(right: 20),
        child: Column(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.surfaceContainerHigh,
                // "No-Line Rule": No border
              ),
              child: ClipOval(
                child: AppImage(
                  imageUrl: category.imageUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              category.name,
              style: AppTextStyles.label.copyWith(
                color: AppColors.onSurface,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
            ),
          ],
        ),
      ),
    );
  }
}
