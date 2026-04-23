import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../utils/app_constants.dart';
import '../screens/cart_screen.dart';

/// Shared glassmorphic app bar with logo + cart badge
/// Strictly follows the "No-Line Rule" and "Noir Editorial" aesthetic
class MahmouthAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showCartIcon;
  final List<Widget>? actions;
  final bool showBackButton;

  const MahmouthAppBar({
    super.key,
    this.title = '',
    this.showCartIcon = true,
    this.actions,
    this.showBackButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: preferredSize,
      child: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: AppBar(
            backgroundColor: AppColors.background.withOpacity(0.8),
            elevation: 0,
            centerTitle: true,
            automaticallyImplyLeading: showBackButton,
            leadingWidth: showBackButton ? 48 : 0,
            leading: showBackButton
                ? IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new_rounded,
                        color: AppColors.onSurface, size: 20),
                    onPressed: () => Navigator.pop(context),
                  )
                : null,
            title: title.isNotEmpty
                ? Text(title, style: AppTextStyles.h3)
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Logo M mark
                      Container(
                        width: 32,
                        height: 32,
                        decoration: const BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          shape: BoxShape.circle,
                        ),
                        child: const ClipOval(
                          child: AppImage(
                            imageUrl: AppConstants.logoMarkPath,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text('MAHMOOTH', style: AppTextStyles.logoText),
                    ],
                  ),
            actions: [
              if (showCartIcon) const _CartIconButton(),
              if (actions != null) ...actions!,
              const SizedBox(width: 8),
            ],
            // "No-Line Rule": Removed the divider line from bottom
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _CartIconButton extends StatelessWidget {
  const _CartIconButton();

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (_, cart, __) => Stack(
        alignment: Alignment.center,
        children: [
          IconButton(
            icon: const Icon(Icons.shopping_bag_outlined,
                color: AppColors.onSurface),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CartScreen()),
            ),
          ),
          if (cart.itemCount > 0)
            Positioned(
              top: 8,
              right: 6,
              child: Container(
                padding: const EdgeInsets.all(3),
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                constraints:
                    const BoxConstraints(minWidth: 16, minHeight: 16),
                child: Text(
                  '${cart.itemCount}',
                  style: const TextStyle(
                    color: AppColors.surfaceContainerLowest,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Gold gradient primary button with Ambient Shadows
/// Strictly follows the "Aurum Pillar" and "Elevation" specs
class GoldButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final bool isLoading;
  final double? width;

  const GoldButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? double.infinity,
      height: 52,
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(12), // "md" (12px)
        boxShadow: [
          // "Ambient Shadow": ultra-diffused, felt not seen
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 40,
            offset: const Offset(0, 20),
          ),
          // "Gold-Tinted Shadow": mimicking light reflection
          BoxShadow(
            color: AppColors.primary.withOpacity(0.04),
            blurRadius: 40,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: isLoading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  color: AppColors.surfaceContainerLowest,
                  strokeWidth: 2.5,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, color: AppColors.surfaceContainerLowest, size: 20),
                    const SizedBox(width: 8),
                  ],
                  Flexible(
                    child: Text(
                      label,
                      style: AppTextStyles.buttonLarge,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

/// Section header with "Editorial" typography
class SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onSeeAll;

  const SectionHeader({super.key, required this.title, this.onSeeAll});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTextStyles.h2),
        if (onSeeAll != null)
          TextButton(
            onPressed: onSeeAll,
            child: Text(
              'See All',
              style: AppTextStyles.label.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }
}

/// Selectable size chip using Tonal Layering (No-Line Rule)
class SizeChip extends StatelessWidget {
  final String size;
  final bool selected;
  final VoidCallback onTap;

  const SizeChip({
    super.key,
    required this.size,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(8), // "md" (8px/12px)
          // "No-Line Rule": Removed the border.all
        ),
        child: Text(
          size,
          style: AppTextStyles.bodyMedium.copyWith(
            color: selected ? AppColors.surfaceContainerLowest : AppColors.onSurface,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}

/// Selectable color circle with Ambient Atmosphere
class ColorCircle extends StatelessWidget {
  final String colorName;
  final bool selected;
  final VoidCallback onTap;

  const ColorCircle({
    super.key,
    required this.colorName,
    required this.selected,
    required this.onTap,
  });

  Color get _color {
    final map = {
      'white': const Color(0xFFF5F5F5),
      'black': const Color(0xFF0A0A0A),
      'navy': const Color(0xFF1B264F),
      'light blue': const Color(0xFF90CAF9),
      'grey': const Color(0xFF757575),
      'beige': const Color(0xFFD4B896),
      'sage green': const Color(0xFF87A878),
      'charcoal': const Color(0xFF262626),
      'khaki': const Color(0xFFC3B091),
      'olive': const Color(0xFF808000),
      'burgundy': const Color(0xFF800020),
      'camel': const Color(0xFFC19A6B),
      'cognac': const Color(0xFF9B4722),
      'dark brown': const Color(0xFF3B2F2F),
      'tan': const Color(0xFFD2B48C),
      'gold': const Color(0xFFD4AF37),
      'forest green': const Color(0xFF228B22),
      'blue/gold': const Color(0xFF1565C0),
      'black/gold': const Color(0xFF131313),
      'black/silver': const Color(0xFF2D2D2D),
      'grey suede': const Color(0xFF9E9E9E),
      'midnight black': const Color(0xFF000000),
    };
    return map[colorName.toLowerCase()] ?? AppColors.primary;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Tooltip(
        message: colorName,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.only(right: 12),
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: _color,
            shape: BoxShape.circle,
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.4),
                      blurRadius: 12,
                    )
                  ]
                : [],
          ),
          child: selected
              ? Icon(Icons.check_rounded,
                  color: _color.computeLuminance() > 0.5 ? Colors.black : Colors.white, 
                  size: 16)
              : null,
        ),
      ),
    );
  }
}

/// High-quality image widget with Obsidian background and No-Line rule
class AppImage extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  const AppImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    if (imageUrl.isEmpty) return _errorWidget();
    
    final bool isAsset = imageUrl.startsWith('assets/');
    final bool isNetwork = imageUrl.startsWith('http') || imageUrl.startsWith('blob:');
    
    Widget image;
    if (isAsset) {
      image = Image.asset(
        imageUrl,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (_, __, ___) => _errorWidget(),
      );
    } else if (isNetwork || kIsWeb) {
      image = Image.network(
        imageUrl,
        width: width,
        height: height,
        fit: fit,
        loadingBuilder: (_, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return _loadingWidget();
        },
        errorBuilder: (_, __, ___) => _errorWidget(),
      );
    } else {
      image = const SizedBox.shrink(); // Fixed placeholder
    }

    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: image);
    }
    return image;
  }

  Widget _loadingWidget() {
    return Container(
      width: width,
      height: height,
      color: AppColors.surfaceContainerLow,
      child: const Center(
        child: SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.primary),
        ),
      ),
    );
  }

  Widget _errorWidget() {
    return Container(
      width: width,
      height: height,
      color: AppColors.surfaceContainerLow,
      child: const Icon(Icons.broken_image_outlined, color: AppColors.onSurfaceVariant),
    );
  }
}
