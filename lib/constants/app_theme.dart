import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:netmirror/constants/app_colors.dart';
import 'package:netmirror/constants/app_fonts.dart';
import 'package:netmirror/constants/app_spacing.dart';

/// Netflix dark theme configuration.
abstract final class AppTheme {
  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        fontFamily: AppFonts.fontFamily,
        scaffoldBackgroundColor: AppColors.background,
        primaryColor: AppColors.netflixRed,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.netflixRed,
          onPrimary: AppColors.textPrimary,
          secondary: AppColors.surfaceElevated,
          onSecondary: AppColors.textPrimary,
          surface: AppColors.surface,
          onSurface: AppColors.textPrimary,
          error: AppColors.error,
          onError: AppColors.textPrimary,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          foregroundColor: AppColors.textPrimary,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: false,
          systemOverlayStyle: SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.light,
            statusBarBrightness: Brightness.dark,
          ),
          titleTextStyle: TextStyle(
            fontFamily: AppFonts.fontFamily,
            fontSize: AppFonts.sizeTitleSmall,
            fontWeight: AppFonts.bold,
            color: AppColors.textPrimary,
          ),
          iconTheme: IconThemeData(
            color: AppColors.iconDefault,
            size: AppSpacing.iconMd,
          ),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: AppColors.navBarBackground,
          selectedItemColor: AppColors.navBarActive,
          unselectedItemColor: AppColors.navBarInactive,
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          selectedLabelStyle: TextStyle(
            fontFamily: AppFonts.fontFamily,
            fontSize: AppFonts.sizeCaption,
            fontWeight: AppFonts.bold,
          ),
          unselectedLabelStyle: TextStyle(
            fontFamily: AppFonts.fontFamily,
            fontSize: AppFonts.sizeCaption,
            fontWeight: AppFonts.medium,
          ),
        ),
        cardTheme: CardThemeData(
          color: AppColors.surface,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: AppSpacing.borderRadiusSm,
          ),
          margin: EdgeInsets.zero,
        ),
        dividerTheme: const DividerThemeData(
          color: AppColors.divider,
          thickness: 1,
          space: 1,
        ),
        iconTheme: const IconThemeData(
          color: AppColors.iconDefault,
          size: AppSpacing.iconMd,
        ),
        textTheme: TextTheme(
          displayLarge: AppFonts.display,
          headlineLarge: AppFonts.heroTitle,
          headlineMedium: AppFonts.titleLarge,
          headlineSmall: AppFonts.titleMedium,
          titleLarge: AppFonts.titleMedium,
          titleMedium: AppFonts.titleSmall,
          titleSmall: AppFonts.bodyLarge,
          bodyLarge: AppFonts.bodyLarge,
          bodyMedium: AppFonts.bodyMedium,
          bodySmall: AppFonts.bodySmall,
          labelLarge: AppFonts.buttonPrimary,
          labelMedium: AppFonts.buttonSecondary,
          labelSmall: AppFonts.caption,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.netflixRed,
            foregroundColor: AppColors.textPrimary,
            disabledBackgroundColor: AppColors.surfaceElevated,
            disabledForegroundColor: AppColors.textDisabled,
            minimumSize: const Size(0, AppSpacing.buttonHeightLarge),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xl,
              vertical: AppSpacing.md,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: AppSpacing.borderRadiusSm,
            ),
            textStyle: AppFonts.buttonPrimary,
            elevation: 0,
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.textPrimary,
            side: const BorderSide(color: AppColors.textSecondary),
            minimumSize: const Size(0, AppSpacing.buttonHeightLarge),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xl,
              vertical: AppSpacing.md,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: AppSpacing.borderRadiusSm,
            ),
            textStyle: AppFonts.buttonSecondary,
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: AppColors.textSecondary,
            textStyle: AppFonts.bodyMedium,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.surfaceElevated,
          hintStyle: AppFonts.inputHint,
          labelStyle: AppFonts.inputLabel,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          border: OutlineInputBorder(
            borderRadius: AppSpacing.borderRadiusSm,
            borderSide: const BorderSide(color: AppColors.border),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: AppSpacing.borderRadiusSm,
            borderSide: const BorderSide(color: AppColors.border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: AppSpacing.borderRadiusSm,
            borderSide: const BorderSide(color: AppColors.netflixRed),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: AppSpacing.borderRadiusSm,
            borderSide: const BorderSide(color: AppColors.error),
          ),
        ),
        progressIndicatorTheme: const ProgressIndicatorThemeData(
          color: AppColors.progressBar,
          linearTrackColor: AppColors.progressBarBackground,
        ),
        snackBarTheme: SnackBarThemeData(
          backgroundColor: AppColors.surfaceElevated,
          contentTextStyle: AppFonts.bodyMedium.copyWith(
            color: AppColors.textPrimary,
          ),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: AppSpacing.borderRadiusMd,
          ),
        ),
        dialogTheme: DialogThemeData(
          backgroundColor: AppColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: AppSpacing.borderRadiusLg,
          ),
          titleTextStyle: AppFonts.titleMedium,
          contentTextStyle: AppFonts.bodyMedium.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
        bottomSheetTheme: const BottomSheetThemeData(
          backgroundColor: AppColors.backgroundElevated,
          modalBackgroundColor: AppColors.backgroundElevated,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(AppSpacing.radiusLg),
            ),
          ),
        ),
        sliderTheme: const SliderThemeData(
          activeTrackColor: AppColors.netflixRed,
          inactiveTrackColor: AppColors.progressBarBackground,
          thumbColor: AppColors.netflixRed,
          overlayColor: AppColors.hoverOverlay,
        ),
        checkboxTheme: CheckboxThemeData(
          fillColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return AppColors.netflixRed;
            }
            return AppColors.surfaceElevated;
          }),
          checkColor: WidgetStateProperty.all(AppColors.textPrimary),
          side: const BorderSide(color: AppColors.textTertiary),
        ),
        switchTheme: SwitchThemeData(
          thumbColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return AppColors.textPrimary;
            }
            return AppColors.textTertiary;
          }),
          trackColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return AppColors.netflixRed;
            }
            return AppColors.surfaceElevated;
          }),
        ),
        splashColor: AppColors.hoverOverlay,
        highlightColor: AppColors.pressedOverlay,
        hoverColor: AppColors.hoverOverlay,
      );

  /// Gradient overlay used on hero banners (bottom fade to background).
  static const LinearGradient heroGradient = LinearGradient(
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

  /// Side gradient for hero text readability.
  static const LinearGradient heroSideGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      AppColors.scrimMedium,
      Colors.transparent,
    ],
    stops: [0.0, 0.6],
  );
}
