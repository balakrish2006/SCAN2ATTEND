import 'package:flutter/material.dart';

/// Centralized color tokens for SCAN2ATTEND.
/// Houses brand palette, neutral surface colors, and semantic status badge colors.
abstract class AppColors {
  // Brand Palette
  static const Color primary = Color(0xFF3F51B5);       // Indigo
  static const Color primaryDark = Color(0xFF7986CB);   // Light Indigo for dark mode
  static const Color secondary = Color(0xFF009688);     // Teal
  static const Color secondaryDark = Color(0xFF4DB6AC); // Light Teal for dark mode
  static const Color tertiary = Color(0xFF673AB7);      // Deep Purple
  static const Color tertiaryDark = Color(0xFF9575CD);  // Light Purple for dark mode

  // Base Neutrals (Light Theme)
  static const Color bgLight = Color(0xFFF8F9FA);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceLightHighest = Color(0xFFF1F3F4);
  static const Color outlineLight = Color(0xFFBDC1C6);
  static const Color outlineVariantLight = Color(0xFFE0E0E0);
  static const Color textPrimaryLight = Color(0xFF212121);
  static const Color textSecondaryLight = Color(0xFF5F6368);

  // Base Neutrals (Dark Theme)
  static const Color bgDark = Color(0xFF121212);
  static const Color surfaceDark = Color(0xFF1E1E1E);
  static const Color surfaceDarkHighest = Color(0xFF303030);
  static const Color outlineDark = Color(0xFF616161);
  static const Color outlineVariantDark = Color(0xFF303030);
  static const Color textPrimaryDark = Color(0xFFE0E0E0);
  static const Color textSecondaryDark = Color(0xFF9AA0A6);

  // Semantic Status Tonal Badges (Light Theme)
  static const Color presentBgLight = Color(0xFFE8F5E9);
  static const Color presentTextLight = Color(0xFF2E7D32);

  static const Color absentBgLight = Color(0xFFFFEBEE);
  static const Color absentTextLight = Color(0xFFC62828);

  static const Color excusedBgLight = Color(0xFFFFF3E0);
  static const Color excusedTextLight = Color(0xFFEF6C00);

  static const Color activeBgLight = Color(0xFFE8EAF6);
  static const Color activeTextLight = Color(0xFF283593);

  static const Color closedBgLight = Color(0xFFECEFF1);
  static const Color closedTextLight = Color(0xFF37474F);

  static const Color pendingBgLight = Color(0xFFFFFDE7);
  static const Color pendingTextLight = Color(0xFFF57F17);

  static const Color approvedBgLight = Color(0xFFE0F2F1);
  static const Color approvedTextLight = Color(0xFF00695C);

  // Semantic Status Tonal Badges (Dark Theme - 30% Opacity equivalents)
  static const Color presentBgDark = Color(0x4D81C784); // 30% Opacity Light Green
  static const Color presentTextDark = Color(0xFF81C784);

  static const Color absentBgDark = Color(0x4DE57373);  // 30% Opacity Light Red
  static const Color absentTextDark = Color(0xFFE57373);

  static const Color excusedBgDark = Color(0x4DFFB74D); // 30% Opacity Light Orange
  static const Color excusedTextDark = Color(0xFFFFB74D);

  static const Color activeBgDark = Color(0x4D9FA8DA);  // 30% Opacity Light Indigo
  static const Color activeTextDark = Color(0xFF9FA8DA);

  static const Color closedBgDark = Color(0x4DB0BEC5);  // 30% Opacity Light Grey
  static const Color closedTextDark = Color(0xFFB0BEC5);

  static const Color pendingBgDark = Color(0x4DFFF176);  // 30% Opacity Light Yellow
  static const Color pendingTextDark = Color(0xFFFFF176);

  static const Color approvedBgDark = Color(0x4D4DB6AC); // 30% Opacity Light Teal
  static const Color approvedTextDark = Color(0xFF4DB6AC);
}
