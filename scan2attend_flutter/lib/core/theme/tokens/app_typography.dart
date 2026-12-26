import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Centralized typography tokens for SCAN2ATTEND.
/// Outfit font is used for headers/titles, and Inter is used for body/labels.
abstract class AppTypography {
  // Display Style
  static final TextStyle displayLarge = GoogleFonts.outfit(
    fontSize: 32.0,
    fontWeight: FontWeight.bold,
    height: 1.25, // 40px
    letterSpacing: -0.5,
  );

  // Headline Style
  static final TextStyle headlineMedium = GoogleFonts.outfit(
    fontSize: 24.0,
    fontWeight: FontWeight.w600, // Semi-bold
    height: 1.33, // 32px
    letterSpacing: 0.0,
  );

  // Title Styles
  static final TextStyle titleLarge = GoogleFonts.outfit(
    fontSize: 18.0,
    fontWeight: FontWeight.w500, // Medium
    height: 1.33, // 24px
  );

  static final TextStyle titleMedium = GoogleFonts.outfit(
    fontSize: 16.0,
    fontWeight: FontWeight.w500, // Medium
    height: 1.37, // 22px
  );

  // Body Styles
  static final TextStyle bodyLarge = GoogleFonts.inter(
    fontSize: 16.0,
    fontWeight: FontWeight.normal,
    height: 1.5, // 24px
    letterSpacing: 0.15,
  );

  static final TextStyle bodyMedium = GoogleFonts.inter(
    fontSize: 14.0,
    fontWeight: FontWeight.normal,
    height: 1.43, // 20px
    letterSpacing: 0.25,
  );

  // Label Styles
  static final TextStyle labelMedium = GoogleFonts.inter(
    fontSize: 12.0,
    fontWeight: FontWeight.w500, // Medium
    height: 1.33, // 16px
    letterSpacing: 0.5,
  );

  static final TextStyle labelSmall = GoogleFonts.inter(
    fontSize: 10.0,
    fontWeight: FontWeight.w600, // Semi-bold
    height: 1.2, // 12px
    letterSpacing: 1.0,
  );
}
