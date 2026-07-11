import 'package:flutter/material.dart';

/// Netflix-inspired color palette.
abstract final class AppColors {
  // Brand
  static const Color netflixRed = Color(0xFFE50914);
  static const Color netflixRedDark = Color(0xFFB20710);
  static const Color netflixRedLight = Color(0xFFFF1A1A);

  // Backgrounds
  static const Color background = Color(0xFF141414);
  static const Color backgroundElevated = Color(0xFF181818);
  static const Color surface = Color(0xFF1F1F1F);
  static const Color surfaceElevated = Color(0xFF2F2F2F);
  static const Color surfaceHighlight = Color(0xFF3A3A3A);

  // Text
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB3B3B3);
  static const Color textTertiary = Color(0xFF757575);
  static const Color textDisabled = Color(0xFF4D4D4D);

  // UI elements
  static const Color divider = Color(0xFF404040);
  static const Color border = Color(0xFF333333);
  static const Color iconDefault = Color(0xFFE5E5E5);
  static const Color iconMuted = Color(0xFF808080);

  // Overlays & scrims
  static const Color scrimLight = Color(0x66000000);
  static const Color scrimMedium = Color(0x99000000);
  static const Color scrimHeavy = Color(0xCC000000);
  static const Color gradientBottom = Color(0xFF141414);
  static const Color gradientTop = Color(0x00141414);

  // Interactive states
  static const Color hoverOverlay = Color(0x1AFFFFFF);
  static const Color pressedOverlay = Color(0x33FFFFFF);
  static const Color focusRing = Color(0xFFE50914);

  // Semantic
  static const Color success = Color(0xFF46D369);
  static const Color warning = Color(0xFFFFB800);
  static const Color error = Color(0xFFE50914);
  static const Color info = Color(0xFF54B9FF);

  // Rating badges
  static const Color maturityRed = Color(0xFFE50914);
  static const Color maturityOrange = Color(0xFFFF6B00);
  static const Color maturityGreen = Color(0xFF46D369);

  // Bottom navigation
  static const Color navBarBackground = Color(0xFF141414);
  static const Color navBarActive = Color(0xFFFFFFFF);
  static const Color navBarInactive = Color(0xFF757575);

  // Progress & playback
  static const Color progressBar = Color(0xFFE50914);
  static const Color progressBarBackground = Color(0xFF4D4D4D);
  static const Color progressBarBuffer = Color(0xFF808080);

  // Shimmer / skeleton loading
  static const Color shimmerBase = Color(0xFF2F2F2F);
  static const Color shimmerHighlight = Color(0xFF3A3A3A);
}
