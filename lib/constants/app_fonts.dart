import 'package:flutter/material.dart';
import 'package:netmirror/constants/app_colors.dart';

/// Typography scale and text styles for the Netflix-style UI.
///
/// Uses system sans-serif as a stand-in for Netflix Sans.
/// Add custom font files under `assets/fonts/` and set [fontFamily]
/// when you have the actual Netflix Sans assets.
abstract final class AppFonts {
  static const String fontFamily = 'NetflixSans';
  static const String fontFamilyFallback = '.AppleSystemUIFont';

  // Font sizes
  static const double sizeDisplay = 32;
  static const double sizeHeroTitle = 28;
  static const double sizeTitleLarge = 24;
  static const double sizeTitleMedium = 20;
  static const double sizeTitleSmall = 18;
  static const double sizeBodyLarge = 16;
  static const double sizeBodyMedium = 14;
  static const double sizeBodySmall = 12;
  static const double sizeCaption = 11;
  static const double sizeOverline = 10;

  // Font weights
  static const FontWeight light = FontWeight.w300;
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
  static const FontWeight black = FontWeight.w900;

  // Letter spacing
  static const double letterSpacingTight = -0.5;
  static const double letterSpacingNormal = 0;
  static const double letterSpacingWide = 0.5;
  static const double letterSpacingButton = 1.2;

  // Line heights
  static const double lineHeightTight = 1.1;
  static const double lineHeightNormal = 1.4;
  static const double lineHeightRelaxed = 1.6;

  static TextStyle _base({
    required double fontSize,
    required FontWeight fontWeight,
    required Color color,
    double? height,
    double? letterSpacing,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontFamilyFallback: const [fontFamilyFallback, 'Roboto', 'sans-serif'],
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  // Display & hero
  static TextStyle get display => _base(
        fontSize: sizeDisplay,
        fontWeight: bold,
        color: AppColors.textPrimary,
        height: lineHeightTight,
        letterSpacing: letterSpacingTight,
      );

  static TextStyle get heroTitle => _base(
        fontSize: sizeHeroTitle,
        fontWeight: bold,
        color: AppColors.textPrimary,
        height: lineHeightTight,
      );

  // Section titles (e.g. "Trending Now", "Top Picks")
  static TextStyle get sectionTitle => _base(
        fontSize: sizeTitleMedium,
        fontWeight: bold,
        color: AppColors.textPrimary,
        height: lineHeightTight,
      );

  static TextStyle get titleLarge => _base(
        fontSize: sizeTitleLarge,
        fontWeight: bold,
        color: AppColors.textPrimary,
      );

  static TextStyle get titleMedium => _base(
        fontSize: sizeTitleMedium,
        fontWeight: semiBold,
        color: AppColors.textPrimary,
      );

  static TextStyle get titleSmall => _base(
        fontSize: sizeTitleSmall,
        fontWeight: semiBold,
        color: AppColors.textPrimary,
      );

  // Body text
  static TextStyle get bodyLarge => _base(
        fontSize: sizeBodyLarge,
        fontWeight: regular,
        color: AppColors.textPrimary,
        height: lineHeightNormal,
      );

  static TextStyle get bodyMedium => _base(
        fontSize: sizeBodyMedium,
        fontWeight: regular,
        color: AppColors.textSecondary,
        height: lineHeightNormal,
      );

  static TextStyle get bodySmall => _base(
        fontSize: sizeBodySmall,
        fontWeight: regular,
        color: AppColors.textSecondary,
        height: lineHeightNormal,
      );

  // Metadata (duration, year, rating)
  static TextStyle get metadata => _base(
        fontSize: sizeBodySmall,
        fontWeight: medium,
        color: AppColors.textTertiary,
      );

  static TextStyle get caption => _base(
        fontSize: sizeCaption,
        fontWeight: regular,
        color: AppColors.textTertiary,
      );

  static TextStyle get overline => _base(
        fontSize: sizeOverline,
        fontWeight: bold,
        color: AppColors.textSecondary,
        letterSpacing: letterSpacingWide,
      );

  // Buttons
  static TextStyle get buttonPrimary => _base(
        fontSize: sizeBodyMedium,
        fontWeight: bold,
        color: AppColors.textPrimary,
        letterSpacing: letterSpacingButton,
      );

  static TextStyle get buttonSecondary => _base(
        fontSize: sizeBodyMedium,
        fontWeight: semiBold,
        color: AppColors.textPrimary,
      );

  static TextStyle get buttonSmall => _base(
        fontSize: sizeBodySmall,
        fontWeight: bold,
        color: AppColors.textPrimary,
        letterSpacing: letterSpacingButton,
      );

  // Navigation
  static TextStyle get navLabel => _base(
        fontSize: sizeCaption,
        fontWeight: medium,
        color: AppColors.navBarInactive,
      );

  static TextStyle get navLabelActive => _base(
        fontSize: sizeCaption,
        fontWeight: bold,
        color: AppColors.navBarActive,
      );

  // Input fields
  static TextStyle get input => _base(
        fontSize: sizeBodyLarge,
        fontWeight: regular,
        color: AppColors.textPrimary,
      );

  static TextStyle get inputLabel => _base(
        fontSize: sizeBodySmall,
        fontWeight: regular,
        color: AppColors.textTertiary,
      );

  static TextStyle get inputHint => _base(
        fontSize: sizeBodyLarge,
        fontWeight: regular,
        color: AppColors.textTertiary,
      );

  // Maturity rating badge
  static TextStyle get maturityBadge => _base(
        fontSize: sizeCaption,
        fontWeight: bold,
        color: AppColors.textPrimary,
        letterSpacing: letterSpacingWide,
      );
}
