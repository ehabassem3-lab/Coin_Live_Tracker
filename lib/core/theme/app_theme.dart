
import 'package:material_ui/material_ui.dart';

class AppTheme {
  AppTheme._();

  // Light palette
  static const Color lightPrimary = Color(0xFF2878F0);
  static const Color lightOnPrimary = Color(0xFFFFFFFF);

  static const Color lightSecondary = Color(0xFF00AFA0);
  static const Color lightOnSecondary = Color(0xFFFFFFFF);

  static const Color lightBackground = Color(0xFFF0F7FF);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceVariant = Color(0xFFE1EEFC);

  static const Color lightOnSurface = Color(0xFF172B4D);
  static const Color lightOnSurfaceVariant = Color(0xFF637B99);

  static const Color lightOutline = Color(0xFFCADBED);

  // Dark palette
  static const Color darkPrimary = Color(0xFF75B5FF);
  static const Color darkOnPrimary = Color(0xFF082B50);

  static const Color darkSecondary = Color(0xFF45D6C5);
  static const Color darkOnSecondary = Color(0xFF003B36);

  static const Color darkBackground = Color(0xFF0A1426);
  static const Color darkSurface = Color(0xFF14233B);
  static const Color darkSurfaceVariant = Color(0xFF203653);

  static const Color darkOnSurface = Color(0xFFEAF3FF);
  static const Color darkOnSurfaceVariant = Color(0xFFA2B8D2);

  static const Color darkOutline = Color(0xFF344B68);

  // Weather semantic colors
  static const Color sunnyLight = Color(0xFFFFA928);
  static const Color sunnyDark = Color(0xFFFFC45C);

  static const Color rainLight = Color(0xFF3485E8);
  static const Color rainDark = Color(0xFF75B5FF);

  static const Color cloudyLight = Color(0xFF7894B5);
  static const Color cloudyDark = Color(0xFFA7BED8);

  static const Color snowLight = Color(0xFF70BDEB);
  static const Color snowDark = Color(0xFF9ADFFF);

  static const Color alertLight = Color(0xFFE5484D);
  static const Color alertDark = Color(0xFFFF777C);

  static ThemeData get lightTheme => _buildTheme(Brightness.light);

  static ThemeData get darkTheme => _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    final colorScheme = ColorScheme.fromSeed(
      seedColor: isDark ? darkPrimary : lightPrimary,
      brightness: brightness,
    ).copyWith(
      primary: isDark ? darkPrimary : lightPrimary,
      onPrimary: isDark ? darkOnPrimary : lightOnPrimary,

      secondary: isDark ? darkSecondary : lightSecondary,
      onSecondary: isDark ? darkOnSecondary : lightOnSecondary,

      surface: isDark ? darkSurface : lightSurface,
      onSurface: isDark ? darkOnSurface : lightOnSurface,

      surfaceContainerHighest:
          isDark ? darkSurfaceVariant : lightSurfaceVariant,

      onSurfaceVariant:
          isDark ? darkOnSurfaceVariant : lightOnSurfaceVariant,

      outline: isDark ? darkOutline : lightOutline,

      error: isDark ? alertDark : alertLight,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor:
          isDark ? darkBackground : lightBackground,
    );
  }
}
