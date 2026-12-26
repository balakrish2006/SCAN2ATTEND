import 'package:flutter/material.dart';

/// Centralized border radius tokens for SCAN2ATTEND.
/// Ensures consistent rounding properties across cards, inputs, and modals.
abstract class AppRadius {
  // Raw Double Values
  static const double controlValue = 6.0;
  static const double buttonValue = 12.0;
  static const double cardValue = 16.0;
  static const double sheetValue = 24.0;

  // BorderRadius Objects
  static final BorderRadius control = BorderRadius.circular(controlValue);
  static final BorderRadius button = BorderRadius.circular(buttonValue);
  static final BorderRadius card = BorderRadius.circular(cardValue);
  static final BorderRadius sheet = BorderRadius.circular(sheetValue);
}
