import 'package:material_ui/material_ui.dart';

class AppTheme {
  AppTheme._();

  // Light palette
  static const Color lightPrimary = Color(0xFF1A73E8);
  static const Color lightOnPrimary = Color(0xFFFFFFFF);
  static const Color lightSecondary = Color(0xFF00897B);
  static const Color lightOnSecondary = Color(0xFFFFFFFF);
  static const Color lightBackground = Color(0xFFF4F7FB);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceVariant = Color(0xFFE6ECF5);
  static const Color lightOnSurface = Color(0xFF0F172A);
  static const Color lightOnSurfaceVariant = Color(0xFF475569);
  static const Color lightOutline = Color(0xFFCBD5E1);

  // Dark palette
  static const Color darkPrimary = Color(0xFF66A6FF);
  static const Color darkOnPrimary = Color(0xFF061E3C);
  static const Color darkSecondary = Color(0xFF4DD0C1);
  static const Color darkOnSecondary = Color(0xFF032925);
  static const Color darkBackground = Color(0xFF0B101B);
  static const Color darkSurface = Color(0xFF131B2E);
  static const Color darkSurfaceVariant = Color(0xFF1E2942);
  static const Color darkOnSurface = Color(0xFFF1F5F9);
  static const Color darkOnSurfaceVariant = Color(0xFF94A3B8);
  static const Color darkOutline = Color(0xFF2D3B59);

  // Weather semantic accents
  static const Color sunnyLight = Color(0xFFF59E0B);
  static const Color sunnyDark = Color(0xFFFBBF24);
  static const Color rainLight = Color(0xFF2563EB);
  static const Color rainDark = Color(0xFF60A5FA);
  static const Color alertLight = Color(0xFFDC2626);
  static const Color alertDark = Color(0xFFF87171);

  static ThemeData get lightTheme => _buildTheme(Brightness.light);

  static ThemeData get darkTheme => _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: isDark ? darkPrimary : lightPrimary,
      onPrimary: isDark ? darkOnPrimary : lightOnPrimary,
      secondary: isDark ? darkSecondary : lightSecondary,
      onSecondary: isDark ? darkOnSecondary : lightOnSecondary,
      error: isDark ? alertDark : alertLight,
      onError: isDark ? Color(0xFF2B0606) : Color(0xFFFFFFFF),
      surface: isDark ? darkSurface : lightSurface,
      onSurface: isDark ? darkOnSurface : lightOnSurface,
      surfaceContainerHighest: isDark ? darkSurfaceVariant : lightSurfaceVariant,
      onSurfaceVariant: isDark ? darkOnSurfaceVariant : lightOnSurfaceVariant,
      outline: isDark ? darkOutline : lightOutline,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: isDark ? darkBackground : lightBackground,
    );
  }
}