import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Colours of the auth book (warm paper, ink, terracotta, teal).
abstract final class BookColors {
  static const paper = Color(0xFFF6F0E4);
  static const paperLight = Color(0xFFFFFBF2);
  static const ink = Color(0xFF1B2430);
  static const terracotta = Color(0xFFB4441F);
  static const teal = Color(0xFF1F6F6B);
  static const tealDark = Color(0xFF17524F);
  static const gold = Color(0xFFD9A441);
  static const goldBright = Color(0xFFE9B949);
  static const cream = Color(0xFFE8DCC3);
  static const border = Color(0xFFCDBFA6);
  static const line = Color(0xFFE0D4BC);
  static const muted = Color(0xFF5A4F42);
  static const shelf = Color(0xFF8A5A3B);
  static const blue = Color(0xFF5B6FA8);
  static const plum = Color(0xFF8E3B4E);
}

abstract final class BookText {
  /// Headings (Fraunces, a serif with a book feel).
  static TextStyle serif({
    double size = 30,
    Color color = BookColors.ink,
    FontWeight weight = FontWeight.w600,
    double? height,
  }) =>
      GoogleFonts.fraunces(
          fontSize: size, color: color, fontWeight: weight, height: height);

  /// Body text (Inter).
  static TextStyle sans({
    double size = 15,
    Color color = BookColors.muted,
    FontWeight weight = FontWeight.w400,
    double? letterSpacing,
    double? height,
  }) =>
      GoogleFonts.inter(
        fontSize: size,
        color: color,
        fontWeight: weight,
        letterSpacing: letterSpacing,
        height: height,
      );

  /// Letter spacing looks good in English capitals but breaks Arabic
  /// letters apart, so Arabic gets none.
  static double tracking(BuildContext context, double value) =>
      Localizations.localeOf(context).languageCode == 'ar' ? 0 : value;
}
