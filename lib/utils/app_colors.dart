import 'package:flutter/material.dart';

/// MAHMOOTH Noir Editorial Color Palette
/// Extracted from project 8704965345654846590
class AppColors {
  AppColors._();

  // Core Obsidian & Aurum Palette
  static const Color background = Color(0xFF131313);       // Base Surface
  static const Color primary = Color(0xFFF2CA50);          // High-intent Gold
  static const Color primaryContainer = Color(0xFFD4AF37); // Rich Gold Container
  static const Color onSurface = Color(0xFFE2E2E2);        // Ivory High Contrast
  static const Color onSurfaceVariant = Color(0xFFD0C5AF); // Muted Bronze Text
  
  // Surface Hierarchy (Tonal Layering)
  static const Color surfaceContainerLowest = Color(0xFF0E0E0E);
  static const Color surfaceContainerLow = Color(0xFF1B1B1B);
  static const Color surfaceContainer = Color(0xFF1F1F1F);
  static const Color surfaceContainerHigh = Color(0xFF2A2A2A);
  static const Color surfaceContainerHighest = Color(0xFF353535);
  
  // Functional Tones
  static const Color outline = Color(0xFF99907C);
  static const Color outlineVariant = Color(0xFF4D4635);
  static const Color error = Color(0xFFFFB4AB);
  static const Color success = Color(0xFF4CAF50);
  static const Color info = Color(0xFF2196F3);

  // Legacy mappings (maintained for compatibility where needed)
  static const Color secondary = Color(0xFFA6892E);
  static const Color accent = primary;
  static const Color surface = background;
  static const Color card = surfaceContainerLow;
  static const Color textPrimary = onSurface;
  static const Color textSecondary = onSurfaceVariant;
  static const Color textHint = outline;
  static const Color textDark = surfaceContainerLowest;
  static const Color divider = outlineVariant;
  static const Color border = outlineVariant;
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color surfaceLight = surfaceContainerLow;
  static const Color transparent = Colors.transparent;

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFF2CA50), Color(0xFFD4AF37)],
  );

  static const LinearGradient accentGradient = primaryGradient;

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x00000000), Color(0xCC131313)],
  );
}
