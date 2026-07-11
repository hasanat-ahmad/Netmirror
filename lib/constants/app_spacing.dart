import 'package:flutter/material.dart';

/// Spacing, sizing, and layout constants used across the app.
abstract final class AppSpacing {
  // Base spacing scale
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;

  // Screen padding
  static const double screenPaddingHorizontal = 16;
  static const double screenPaddingVertical = 16;

  static const EdgeInsets screenPadding = EdgeInsets.symmetric(
    horizontal: screenPaddingHorizontal,
    vertical: screenPaddingVertical,
  );

  static const EdgeInsets screenPaddingHorizontalOnly = EdgeInsets.symmetric(
    horizontal: screenPaddingHorizontal,
  );

  // Section spacing
  static const double sectionGap = 24;
  static const double rowTitleBottom = 12;
  static const double cardGap = 8;

  // Border radius
  static const double radiusXs = 2;
  static const double radiusSm = 4;
  static const double radiusMd = 6;
  static const double radiusLg = 8;
  static const double radiusXl = 12;
  static const double radiusFull = 999;

  static const BorderRadius borderRadiusSm = BorderRadius.all(
    Radius.circular(radiusSm),
  );
  static const BorderRadius borderRadiusMd = BorderRadius.all(
    Radius.circular(radiusMd),
  );
  static const BorderRadius borderRadiusLg = BorderRadius.all(
    Radius.circular(radiusLg),
  );

  // App bar
  static const double appBarHeight = 56;
  static const double appBarExpandedHeight = 400;

  // Bottom navigation
  static const double bottomNavHeight = 56;
  static const double bottomNavIconSize = 24;

  // Poster & thumbnail dimensions (Netflix uses ~2:3 for posters)
  static const double posterAspectRatio = 2 / 3;
  static const double bannerAspectRatio = 16 / 9;
  static const double thumbnailWidth = 120;
  static const double thumbnailHeight = 180;
  static const double rowPosterHeight = 150;
  static const double heroBannerHeight = 500;

  // Card hover expansion (Netflix-style row preview)
  static const double cardHoverScale = 1.3;
  static const double cardDefaultWidth = 120;

  // Buttons
  static const double buttonHeightLarge = 48;
  static const double buttonHeightMedium = 40;
  static const double buttonHeightSmall = 32;
  static const double buttonIconSize = 20;
  static const double playButtonSize = 48;

  // Icons
  static const double iconSm = 16;
  static const double iconMd = 24;
  static const double iconLg = 32;
  static const double iconXl = 48;

  // Input fields
  static const double inputHeight = 50;
  static const double inputBorderWidth = 1;

  // Progress bar
  static const double progressBarHeight = 4;
  static const double progressBarHeightLarge = 6;

  // Logo
  static const double logoSizeSmall = 24;
  static const double logoSizeMedium = 40;
  static const double logoSizeLarge = 80;
  static const double logoSizeExtraLarge = 100;

  // Elevation
  static const double elevationLow = 2;
  static const double elevationMedium = 6;
  static const double elevationHigh = 12;
}
