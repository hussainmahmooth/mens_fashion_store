import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../providers/cart_provider.dart';
import '../providers/wishlist_provider.dart';
import '../providers/auth_provider.dart';
import '../widgets/common_widgets.dart';
import 'home_screen.dart';
import 'product_listing_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';
import 'wishlist_screen.dart';

/// Bottom navigation shell — holds the main tabs
class MainNavScreen extends StatefulWidget {
  const MainNavScreen({super.key});

  @override
  State<MainNavScreen> createState() => _MainNavScreenState();
}

class _MainNavScreenState extends State<MainNavScreen> {
  int _currentIndex = 0;

  static const List<_NavItem> _navItems = [
    _NavItem(
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
      label: 'Home',
      type: _NavItemType.standard,
    ),
    _NavItem(
      icon: Icons.grid_view_outlined,
      activeIcon: Icons.grid_view_rounded,
      label: 'Shop',
      type: _NavItemType.standard,
    ),
    _NavItem(
      icon: Icons.favorite_outline_rounded,
      activeIcon: Icons.favorite_rounded,
      label: 'Wishlist',
      type: _NavItemType.wishlist,
    ),
    _NavItem(
      icon: Icons.shopping_bag_outlined,
      activeIcon: Icons.shopping_bag_rounded,
      label: 'Cart',
      type: _NavItemType.cart,
    ),
    _NavItem(
      icon: Icons.person_outline_rounded,
      activeIcon: Icons.person_rounded,
      label: 'Profile',
      type: _NavItemType.profile,
    ),
  ];

  final List<Widget> _screens = const [
    HomeScreen(),
    ProductListingScreen(),
    WishlistScreen(),
    CartScreen(),
    ProfileScreen(),
  ];

  Widget _buildIcon(BuildContext context, _NavItem item, bool isActive) {
    Widget iconWidget;

    if (item.type == _NavItemType.profile) {
      final auth = context.watch<AuthProvider>();
      if (auth.isLoggedIn && auth.currentUser?.avatarUrl != null && auth.currentUser!.avatarUrl.isNotEmpty) {
        iconWidget = Container(
          width: 26,
          height: 26,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: isActive ? AppColors.accent : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: ClipOval(
            child: AppImage(
              imageUrl: auth.currentUser!.avatarUrl,
              fit: BoxFit.cover,
            ),
          ),
        );
      } else {
        iconWidget = Icon(
          isActive ? item.activeIcon : item.icon,
          color: isActive ? AppColors.accent : AppColors.textHint,
          size: 24,
        );
      }
    } else {
      iconWidget = Icon(
        isActive ? item.activeIcon : item.icon,
        color: isActive ? AppColors.accent : AppColors.textHint,
        size: 24,
      );
    }

    if (item.type == _NavItemType.cart) {
      final count = context.watch<CartProvider>().itemCount;
      if (count > 0) {
        return Badge(
          label: Text(count.toString()),
          backgroundColor: AppColors.error,
          child: iconWidget,
        );
      }
    } else if (item.type == _NavItemType.wishlist) {
      final count = context.watch<WishlistProvider>().count;
      if (count > 0) {
        return Badge(
          label: Text(count.toString()),
          backgroundColor: AppColors.info,
          child: iconWidget,
        );
      }
    }

    return iconWidget;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        backgroundColor: AppColors.primary,
        selectedItemColor: AppColors.accent,
        unselectedItemColor: AppColors.textHint,
        type: BottomNavigationBarType.fixed,
        items: _navItems.map((item) => BottomNavigationBarItem(
          icon: _buildIcon(context, item, _currentIndex == _navItems.indexOf(item)),
          label: item.label,
        )).toList(),
      ),
    );
  }
}

enum _NavItemType { standard, cart, wishlist, profile }

class _NavItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final _NavItemType type;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    this.type = _NavItemType.standard,
  });
}
