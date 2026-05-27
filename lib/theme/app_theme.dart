// lib/theme/app_theme.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppColors {
  AppColors._();
  static const Color lightBg      = Color(0xFFF8F5F0);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightText    = Color(0xFF1A1A2E);
  static const Color lightDim     = Color(0xFF6A6A8A);
  static const Color lightBorder  = Color(0xFFE4DDD4);
  static const Color lightAccent  = Color(0xFF8B4513);
  static const Color lightSoft    = Color(0xFFF0E8E0);
  static const Color darkBg       = Color(0xFF0F1726);
  static const Color darkSurface  = Color(0xFF1A2540);
  static const Color darkText     = Color(0xFFF0EAE0);
  static const Color darkDim      = Color(0xFF8A93B0);
  static const Color darkBorder   = Color(0xFF253050);
  static const Color darkAccent   = Color(0xFFC4925A);
  static const Color darkSoft     = Color(0xFF1E2F4A);
  static const Color gold         = Color(0xFFB8966A);
  static const Color greek        = Color(0xFF9B8EC4);
}

class AppTheme {
  AppTheme._();

  static ThemeData light() => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightBg,
    colorScheme: const ColorScheme.light(
      primary: AppColors.lightAccent,
      secondary: AppColors.gold,
      surface: AppColors.lightSurface,
      onPrimary: Colors.white,
      onSurface: AppColors.lightText,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.lightBg,
      foregroundColor: AppColors.lightText,
      elevation: 0,
      centerTitle: true,
      scrolledUnderElevation: 1,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    ),
    dividerColor: AppColors.lightBorder,
    sliderTheme: SliderThemeData(
      activeTrackColor: AppColors.lightAccent,
      thumbColor: AppColors.lightAccent,
      inactiveTrackColor: AppColors.lightBorder,
      overlayColor: AppColors.lightAccent.withOpacity(0.15),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? AppColors.lightAccent : Colors.white,
      ),
      trackColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected)
            ? AppColors.lightAccent.withOpacity(0.5)
            : AppColors.lightBorder,
      ),
    ),
  );

  static ThemeData dark() => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkBg,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.darkAccent,
      secondary: AppColors.gold,
      surface: AppColors.darkSurface,
      onPrimary: AppColors.darkBg,
      onSurface: AppColors.darkText,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.darkBg,
      foregroundColor: AppColors.darkText,
      elevation: 0,
      centerTitle: true,
      scrolledUnderElevation: 1,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    ),
    dividerColor: AppColors.darkBorder,
    sliderTheme: SliderThemeData(
      activeTrackColor: AppColors.darkAccent,
      thumbColor: AppColors.darkAccent,
      inactiveTrackColor: AppColors.darkBorder,
      overlayColor: AppColors.darkAccent.withOpacity(0.15),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? AppColors.darkAccent : AppColors.darkDim,
      ),
      trackColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected)
            ? AppColors.darkAccent.withOpacity(0.5)
            : AppColors.darkBorder,
      ),
    ),
  );
}
