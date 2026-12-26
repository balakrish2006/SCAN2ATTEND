import 'package:flutter/material.dart';

/// Centralized animation speed and transition curves for SCAN2ATTEND.
/// Ensures consistent UX motion dynamics.
abstract class AppMotion {
  // Durations
  static const Duration durationShort = Duration(milliseconds: 150);
  static const Duration durationMedium = Duration(milliseconds: 250);
  static const Duration durationLong = Duration(milliseconds: 350);

  // Curves
  static const Curve curveStandard = Curves.easeInOutCubic;
  static const Curve curveStandardDecelerate = Curves.easeOutCubic;
}
