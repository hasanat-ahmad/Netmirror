import 'package:flutter/material.dart';
import 'package:netmirror/constants/app_colors.dart';

/// Reusable gradients for Netflix-style UI overlays and backgrounds.
abstract final class AppGradients {
  static const LinearGradient heroBottomFade = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Colors.transparent,
      AppColors.scrimLight,
      AppColors.scrimMedium,
      AppColors.background,
    ],
    stops: [0.0, 0.4, 0.7, 1.0],
  );

  static const LinearGradient heroLeftFade = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      AppColors.scrimHeavy,
      AppColors.scrimMedium,
      Colors.transparent,
    ],
    stops: [0.0, 0.3, 0.7],
  );

  static const LinearGradient cardHoverOverlay = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Colors.transparent,
      AppColors.scrimMedium,
    ],
    stops: [0.5, 1.0],
  );

  static const LinearGradient topBarScrim = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      AppColors.scrimHeavy,
      Colors.transparent,
    ],
    stops: [0.0, 1.0],
  );

  static const LinearGradient redAccent = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      AppColors.netflixRedLight,
      AppColors.netflixRed,
      AppColors.netflixRedDark,
    ],
  );

  static const LinearGradient shimmer = LinearGradient(
    begin: Alignment(-1.0, 0.0),
    end: Alignment(2.0, 0.0),
    colors: [
      AppColors.shimmerBase,
      AppColors.shimmerHighlight,
      AppColors.shimmerBase,
    ],
    stops: [0.0, 0.5, 1.0],
  );
}
