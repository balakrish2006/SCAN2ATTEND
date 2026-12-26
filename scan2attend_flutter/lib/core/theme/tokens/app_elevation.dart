import 'package:flutter/material.dart';

/// Centralized elevation and shadow tokens for SCAN2ATTEND.
/// Implements Material 3 subtle elevations and color tonal definitions.
abstract class AppElevation {
  // Raw Elevation Values
  static const double card = 0.0;
  static const double activeCard = 2.0;
  static const double modal = 8.0;

  // BoxShadow Lists
  static final List<BoxShadow> softShadow = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.04),
      blurRadius: 6.0,
      offset: const Offset(0, 3),
    ),
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.02),
      blurRadius: 10.0,
      offset: const Offset(0, 8),
    ),
  ];

  static final List<BoxShadow> modalShadow = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.08),
      blurRadius: 12.0,
      offset: const Offset(0, 4),
    ),
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.04),
      blurRadius: 24.0,
      offset: const Offset(0, 12),
    ),
  ];
}
