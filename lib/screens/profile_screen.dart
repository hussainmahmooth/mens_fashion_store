import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/mock_data.dart';
import '../providers/auth_provider.dart';
import '../providers/wishlist_provider.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../utils/app_constants.dart';
import '../widgets/common_widgets.dart';
import '../widgets/product_card.dart';
import '../widgets/responsive.dart';
import 'login_screen.dart';
import 'settings_screen.dart';
import 'notifications_screen.dart';
import 'edit_profile_screen.dart';
import 'address_book_screen.dart';
import 'help_support_screen.dart';
import 'orders_screen.dart';
import 'wishlist_screen.dart';

/// MAHMOOTH Profile Screen
/// Implements "Noir Editorial" style with tonal layering and serif typography
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const MahmouthAppBar(title: 'MY PROFILE'),
      body: Consumer<AuthProvider>(
        builder: (_, auth, __) {
          if (!auth.isLoggedIn || auth.currentUser == null) {
            return _buildGuestView(context);
          }
          return SingleChildScrollView(
            child: Column(
              children: [
                _buildProfileHeader(context, auth),
                const SizedBox(height: 16),
                _buildStats(context),
                const SizedBox(height: 32),
                _buildMenuSection(context, auth),
                const SizedBox(height: 48),
                _buildWishlistPreview(context),
                const SizedBox(height: 48),
                _buildRecentOrders(),
                const SizedBox(height: 64),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildGuestView(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: const BoxDecoration(
                color: AppColors.surfaceContainerLow,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.person_outline_rounded,
                  color: AppColors.primary, size: 56),
            ),
            const SizedBox(height: 32),
            Text('SIGN IN REQUIRED', style: AppTextStyles.h2),
            const SizedBox(height: 12),
            Text('ACCESS YOUR EXCLUSIVE COLLECTION',
                style: AppTextStyles.labelCaps.copyWith(color: AppColors.textSecondary)),
            const SizedBox(height: 48),
            GoldButton(
              label: 'SIGN IN TO ATELIER',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context, AuthProvider auth) {
    final user = auth.currentUser!;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 40),
      color: AppColors.background,
      child: Column(
        children: [
          Container(
            width: 110,
            height: 110,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary, width: 1),
            ),
            padding: const EdgeInsets.all(4),
            child: ClipOval(
              child: AppImage(
                imageUrl: user.avatarUrl,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(user.name.toUpperCase(), style: AppTextStyles.h1),
          const SizedBox(height: 8),
          Text(user.email, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary)),
          const SizedBox(height: 24),
          GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EditProfileScreen())),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text('EDIT PROFILE', style: AppTextStyles.labelCaps.copyWith(color: AppColors.onSurface)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStats(BuildContext context) {
    return Consumer<WishlistProvider>(
      builder: (_, wishlist, __) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _StatItem('ORDERS', '${MockData.orderHistory.length}'),
          _StatItem('WISHLIST', '${wishlist.count}'),
          const _StatItem('REVIEWS', '3'),
        ],
      ),
    );
  }

  Widget _buildMenuSection(BuildContext context, AuthProvider auth) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          _MenuItem(
            label: 'ORDER HISTORY',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const OrdersScreen())),
          ),
          _MenuItem(
            label: 'SAVED ADDRESSES',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AddressBookScreen())),
          ),
          _MenuItem(
            label: 'NOTIFICATIONS',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsScreen())),
          ),
          _MenuItem(
            label: 'SETTINGS',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen())),
          ),
          _MenuItem(
            label: 'HELP & SUPPORT',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HelpSupportScreen())),
          ),
          _MenuItem(
            label: 'SIGN OUT',
            isDanger: true,
            onTap: () => auth.logout(),
          ),
        ],
      ),
    );
  }

  Widget _buildWishlistPreview(BuildContext context) {
    return Consumer<WishlistProvider>(
      builder: (_, wishlist, __) {
        if (wishlist.count == 0) return const SizedBox.shrink();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('WISHLIST', style: AppTextStyles.labelCaps),
                  GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WishlistScreen())),
                    child: Text('VIEW ALL', style: AppTextStyles.labelCaps.copyWith(color: AppColors.primary)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 240,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                itemCount: wishlist.wishlistProducts.length,
                itemBuilder: (_, i) => Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: ProductCard(product: wishlist.wishlistProducts[i], width: 160),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildRecentOrders() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text('RECENT ORDERS', style: AppTextStyles.labelCaps),
        ),
        const SizedBox(height: 20),
        ...MockData.orderHistory.take(2).map((o) => _OrderTile(order: o)),
      ],
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  const _StatItem(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: AppTextStyles.h2),
        const SizedBox(height: 4),
        Text(label, style: AppTextStyles.labelCaps.copyWith(fontSize: 10, color: AppColors.textSecondary)),
      ],
    );
  }
}

class _MenuItem extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool isDanger;
  const _MenuItem({required this.label, required this.onTap, this.isDanger = false});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
      title: Text(label, 
        style: AppTextStyles.labelCaps.copyWith(
          color: isDanger ? AppColors.error : AppColors.onSurface,
          letterSpacing: 2,
        ),
      ),
      trailing: isDanger ? null : const Icon(Icons.chevron_right_rounded, color: AppColors.outline, size: 20),
    );
  }
}

class _OrderTile extends StatelessWidget {
  final Map<String, dynamic> order;
  const _OrderTile({required this.order});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(24, 0, 24, 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(order['orderId'] as String, style: AppTextStyles.h4),
                const SizedBox(height: 4),
                Text('${order['date']} | ${order['items']} ITEMS', 
                  style: AppTextStyles.labelCaps.copyWith(fontSize: 10, color: AppColors.textSecondary)),
              ],
            ),
          ),
          Text('\$${(order['total'] as double).toStringAsFixed(0)}', style: AppTextStyles.priceSmall),
        ],
      ),
    );
  }
}
