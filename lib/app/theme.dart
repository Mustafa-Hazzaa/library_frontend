import 'package:material_ui/material_ui.dart';

import '../core/constants/app_colors.dart';

class AppTheme {
  AppTheme._(); // private constructor: nobody can create an AppTheme object

  static final light = ThemeData(
    useMaterial3: true,
    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: AppcColors.cerulean,
      onPrimary: Colors.white,
      secondary: AppcColors.tropicalTeal,
      onSecondary: Colors.white,
      secondaryContainer: AppcColors.softApricot,
      onSecondaryContainer: Color(0xFF3B2412),
      tertiary: AppcColors.vibrantCoral,
      onTertiary: Colors.white,
      error: Color(0xFFBA1A1A),
      onError: Colors.white,
      surface: AppcColors.lightYellow,
      onSurface: Color(0xFF1B2B30),
      onSurfaceVariant: Color(0xFF5A7780),
      outlineVariant: Color(0xFFBFD3D9),
    ),
    scaffoldBackgroundColor: const Color(0xFFF4F7F7),
  );

  static final dark = ThemeData(
    useMaterial3: true,
    colorScheme: const ColorScheme(
      brightness: Brightness.dark,
      primary: AppcColors.tropicalTeal,
      onPrimary: Color(0xFF00363A),
      secondary: AppcColors.cerulean,
      onSecondary: Colors.white,
      secondaryContainer: Color(0xFF0F4C52),
      onSecondaryContainer: AppcColors.lightYellow,
      tertiary: AppcColors.vibrantCoral,
      onTertiary: Colors.white,
      error: Color(0xFFFFB4AB),
      onError: Color(0xFF690005),
      surface: Color(0xFF141C1F),
      onSurface: Color(0xFFE3EEF1),
      onSurfaceVariant: Color(0xFF9DB4BB),
      outlineVariant: Color(0xFF34464C),
    ),
    scaffoldBackgroundColor: const Color(0xFF0C1214),
  );
}