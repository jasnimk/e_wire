import 'package:flutter/material.dart';

/// Theme Extension - Use like: context.colors.primary
extension ThemeExtension on BuildContext {
  AppColors get colors => AppColors(this);
}

class AppColors {
  final BuildContext context;
  AppColors(this.context);

  bool get isDark => Theme.of(context).brightness == Brightness.dark;

  // Primary color (indigo)
  Color get primary => isDark ? const Color(0xFF5C6BC0) : const Color(0xFF3F51B5);
  Color get secondary => const Color(0xFF5C6BC0);
  Color get onPrimary => Colors.white; // White text on indigo

  // Basic colors
  Color get yellow => isDark ? const Color(0xFFFFC107) : const Color(0xFFFFD60A);
  Color get red => isDark ? const Color(0xFFEF5350) : const Color(0xFFF44336);
  Color get green => isDark ? const Color(0xFF81C784) : const Color(0xFF4CAF50);
  Color get black => isDark ? Colors.white : Colors.black;
  Color get white => isDark ? const Color(0xFF121212) : Colors.white;
  Color get grey => isDark ? const Color(0xFFB0B0B0) : const Color(0xFF666666);
  Color get lightGrey => isDark ? const Color(0xFF3D3D3D) : const Color(0xFFE0E0E0);
  Color get background => isDark ? const Color(0xFF121212) : const Color(0xFFFAFAFA);

  // Shimmer loading colors
  Color get shimmerBase => grey.withValues(alpha: 0.3);
  Color get shimmerHighlight => grey.withValues(alpha: 0.1);
}

class AppTheme {
  // Legacy constants
  static const Color primaryColor = Color(0xFF3F51B5);
  static const Color secondaryColor = Color(0xFF5C6BC0);
  static const Color accentColor = Color(0xFF7986CB);
  static const Color lightBackground = Color(0xFFFAFAFA);
  static const Color lightSurface = Colors.white;
  static const Color lightTextPrimary = Color(0xFF212121);
  static const Color lightTextSecondary = Color(0xFF757575);
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkSurfaceVariant = Color(0xFF2D2D2D);
  static const Color darkTextPrimary = Color(0xFFE8E8E8);
  static const Color darkTextSecondary = Color(0xFFB0B0B0);

  // Legacy methods
  static Color getPrimaryColor(BuildContext context) => context.colors.primary;
  static Color getTextPrimaryColor(BuildContext context) => context.colors.black;
  static Color getBackgroundColor(BuildContext context) => context.colors.background;
  static Color getSurfaceColor(BuildContext context) => context.colors.white;
  static Color getPriceColor(BuildContext context) => context.colors.black;
  static Color getPriceSecColor(BuildContext context) => context.colors.grey;
  static Color getAccentColor(BuildContext context) => context.colors.primary;
  static Color getCardImageBackground(BuildContext context) => context.colors.lightGrey;
  static Color getSecColor(BuildContext context) => context.colors.grey;

  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: primaryColor,
    scaffoldBackgroundColor: lightBackground,
    colorScheme: const ColorScheme.light(
      primary: primaryColor,
      secondary: secondaryColor,
      tertiary: accentColor,
      surface: Colors.white,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: lightTextPrimary,
      onSurfaceVariant: lightTextSecondary,
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 1,
      shadowColor: Colors.black.withValues(alpha: 0.05),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        shadowColor: Colors.transparent,
      ),
    ),
  );

  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: const Color(0xFF5C6BC0),
    scaffoldBackgroundColor: darkBackground,
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF5C6BC0),
      secondary: Color(0xFF7986CB),
      tertiary: Color(0xFF5C6BC0),
      surface: darkSurface,
      surfaceContainerHighest: darkSurfaceVariant,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: darkTextPrimary,
      onSurfaceVariant: darkTextSecondary,
    ),
    cardTheme: CardThemeData(
      color: darkSurface,
      elevation: 2,
      shadowColor: Colors.black.withValues(alpha: 0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF5C6BC0),
        foregroundColor: Colors.white,
        elevation: 0,
        shadowColor: Colors.transparent,
      ),
    ),
  );
}
