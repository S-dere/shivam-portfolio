import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PortfolioTheme {
  static const Color background = Color(0xFF030303);
  static const Color accent = Color(0xFF00F2FF);
  static const Color secondaryAccent = Color(0xFF7000FF);
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Colors.white70;
  
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      primaryColor: accent,
      textTheme: GoogleFonts.outfitTextTheme(
        ThemeData.dark().textTheme,
      ).apply(
        bodyColor: textPrimary,
        displayColor: textPrimary,
      ),
      colorScheme: const ColorScheme.dark(
        primary: accent,
        secondary: secondaryAccent,
        surface: Color(0xFF121212),
      ),
    );
  }
}
