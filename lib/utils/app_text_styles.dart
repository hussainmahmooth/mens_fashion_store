import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// MAHMOOTH Editorial Typography System
/// Pairing Noto Serif (Headlines) with Manrope (UI/Body)
class AppTextStyles {
  AppTextStyles._();

  // Display / Hero text (Noto Serif)
  static TextStyle get displayLarge => GoogleFonts.notoSerif(
        fontSize: 36,
        fontWeight: FontWeight.w700,
        color: AppColors.onSurface,
        letterSpacing: -1.0,
      );

  static TextStyle get displayMedium => GoogleFonts.notoSerif(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: AppColors.onSurface,
        letterSpacing: -0.5,
      );

  // Headings (Noto Serif)
  static TextStyle get h1 => GoogleFonts.notoSerif(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: AppColors.onSurface,
        letterSpacing: -0.2,
      );

  static TextStyle get h2 => GoogleFonts.notoSerif(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.onSurface,
      );

  static TextStyle get h3 => GoogleFonts.notoSerif(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: AppColors.onSurface,
      );

  static TextStyle get h4 => GoogleFonts.notoSerif(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.onSurface,
      );

  // Body text (Manrope)
  static TextStyle get bodyLarge => GoogleFonts.manrope(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: AppColors.onSurface,
        height: 1.6,
      );

  static TextStyle get bodyMedium => GoogleFonts.manrope(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.onSurfaceVariant,
        height: 1.6,
      );

  static TextStyle get bodySmall => GoogleFonts.manrope(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: AppColors.outline,
        height: 1.4,
      );

  // Button text (Manrope)
  static TextStyle get buttonLarge => GoogleFonts.manrope(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.surfaceContainerLowest,
        letterSpacing: 0.5,
      );

  static TextStyle get buttonMedium => GoogleFonts.manrope(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.surfaceContainerLowest,
        letterSpacing: 0.3,
      );

  // Price text (Manrope)
  static TextStyle get price => GoogleFonts.manrope(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: AppColors.primary,
      );

  static TextStyle get priceSmall => GoogleFonts.manrope(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: AppColors.primary,
      );

  static TextStyle get priceStrikethrough => GoogleFonts.manrope(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.outline,
        decoration: TextDecoration.lineThrough,
      );

  // Label text (Manrope)
  static TextStyle get label => GoogleFonts.manrope(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: AppColors.onSurfaceVariant,
        letterSpacing: 0.5,
      );

  static TextStyle get labelCaps => GoogleFonts.manrope(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: AppColors.outline,
        letterSpacing: 1.2,
      );

  // Special logo text (Noto Serif)
  static TextStyle get logoText => GoogleFonts.notoSerif(
        fontSize: 26,
        fontWeight: FontWeight.w700,
        color: AppColors.primary,
        letterSpacing: 3,
      );
}
