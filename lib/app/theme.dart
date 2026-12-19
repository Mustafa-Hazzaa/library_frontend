
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/constants/app_colors.dart';

class AppTheme {
  AppTheme._();

  static TextTheme _textTheme(Brightness brightness) {
    final base = GoogleFonts.interTextTheme(
      ThemeData(brightness: brightness).textTheme,
    );

    return base.copyWith(
      displayLarge: GoogleFonts.lora(
        textStyle: base.displayLarge,
        fontWeight: FontWeight.bold,
      ),
      displayMedium: GoogleFonts.lora(
        textStyle: base.displayMedium,
        fontWeight: FontWeight.bold,
      ),
      displaySmall: GoogleFonts.lora(
        textStyle: base.displaySmall,
        fontWeight: FontWeight.bold,
      ),
      headlineLarge: GoogleFonts.lora(
        textStyle: base.headlineLarge,
        fontWeight: FontWeight.bold,
      ),
      headlineMedium: GoogleFonts.lora(
        textStyle: base.headlineMedium,
        fontWeight: FontWeight.bold,
      ),
      headlineSmall: GoogleFonts.lora(
        textStyle: base.headlineSmall,
        fontWeight: FontWeight.bold,
      ),
      titleLarge: GoogleFonts.lora(
        textStyle: base.titleLarge,
        fontWeight: FontWeight.bold,
      ),
    );
  }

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
    textTheme: _textTheme(Brightness.light),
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
    textTheme: _textTheme(Brightness.dark),
  );
}
