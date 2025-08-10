import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextTheme {
  // Base text theme using Google Fonts (Raleway)
  static TextTheme get textTheme {
    final base = ThemeData.light().textTheme;

    TextStyle raleway(double size, FontWeight weight, Color color,
        {double? letterSpacing, double? height}) {
      return GoogleFonts.raleway(
        fontSize: size,
        fontWeight: weight,
        color: color,
        letterSpacing: letterSpacing,
        height: height,
      );
    }

    return base.copyWith(
      // Display styles
      displayLarge: raleway(32, FontWeight.w700, Colors.black87, letterSpacing: -0.5),
      displayMedium: raleway(28, FontWeight.w600, Colors.black87, letterSpacing: -0.25),
      displaySmall: raleway(24, FontWeight.w600, Colors.black87),

      // Headline styles
      headlineLarge: raleway(22, FontWeight.w600, Colors.black87),
      headlineMedium: raleway(20, FontWeight.w600, Colors.black87),
      headlineSmall: raleway(18, FontWeight.w600, Colors.black87),

      // Title styles
      titleLarge: raleway(16, FontWeight.w600, Colors.black87),
      titleMedium: raleway(16, FontWeight.w500, Colors.black87),
      titleSmall: raleway(14, FontWeight.w500, Colors.black87),

      // Body styles
      bodyLarge: raleway(16, FontWeight.w400, Colors.black87),
      bodyMedium: raleway(14, FontWeight.w400, Colors.black87),
      bodySmall: raleway(12, FontWeight.w400, Colors.black54),

      // Label styles
      labelLarge: raleway(14, FontWeight.w500, Colors.black87),
      labelMedium: raleway(12, FontWeight.w500, Colors.black87),
      labelSmall: raleway(10, FontWeight.w500, Colors.black54),
    );
  }

  // Custom text styles for specific use cases
  static TextStyle get appBarTitle => GoogleFonts.raleway(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Colors.black87,
      );

  static TextStyle get searchHint => GoogleFonts.raleway(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: Color(0xff858585),
      );

  static TextStyle get categoryText => GoogleFonts.raleway(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: Color(0xff858585),
      );

  static TextStyle get sectionTitle => GoogleFonts.raleway(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: Colors.black87,
      );

  static TextStyle get houseTitle => GoogleFonts.raleway(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      );

  static TextStyle get houseLocation => GoogleFonts.raleway(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: Colors.white70,
      );

  static TextStyle get priceText => GoogleFonts.raleway(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Colors.black,
      );

  static TextStyle get detailTitle => GoogleFonts.raleway(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: Colors.black87,
      );

  static TextStyle get detailLocation => GoogleFonts.raleway(
        fontSize: 18,
        fontWeight: FontWeight.w400,
        color: Colors.grey[600]!,
      );

  static TextStyle get descriptionText => GoogleFonts.raleway(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: Colors.black87,
        height: 1.5,
      );

  static TextStyle get buttonText => GoogleFonts.raleway(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      );

  static TextStyle get menuItemText => GoogleFonts.raleway(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: Colors.white,
      );
}
