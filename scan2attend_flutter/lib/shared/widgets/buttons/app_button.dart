import 'package:flutter/material.dart';
import '../../../core/theme/tokens/app_colors.dart';
import '../../../core/theme/tokens/app_radius.dart';
import '../../../core/theme/tokens/app_spacing.dart';
import '../../../core/theme/tokens/app_typography.dart';
import '../../../core/theme/tokens/app_motion.dart';

enum AppButtonStyle { primary, secondary, outlined }

/// Reusable accessible button component for SCAN2ATTEND.
/// Implements minimum 48x48 touch targets, supports text wrapping under font scaling,
/// and includes loading states.
class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final AppButtonStyle style;
  final bool isLoading;
  final IconData? icon;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.style = AppButtonStyle.primary,
    this.isLoading = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bool isEnabled = onPressed != null && !isLoading;

    // Resolve Colors based on style
    Color getBgColor() {
      if (!isEnabled) {
        return isDark ? AppColors.surfaceDarkHighest : AppColors.surfaceLightHighest;
      }
      switch (style) {
        case AppButtonStyle.primary:
          return isDark ? AppColors.primaryDark : AppColors.primary;
        case AppButtonStyle.secondary:
          return isDark ? const Color(0xFF283593) : AppColors.activeBgLight;
        case AppButtonStyle.outlined:
          return Colors.transparent;
      }
    }

    Color getFgColor() {
      if (!isEnabled) {
        return isDark ? AppColors.outlineDark : AppColors.outlineLight;
      }
      switch (style) {
        case AppButtonStyle.primary:
          return isDark ? const Color(0xFF1A237E) : AppColors.surfaceLight;
        case AppButtonStyle.secondary:
          return isDark ? AppColors.primaryDark : AppColors.primary;
        case AppButtonStyle.outlined:
          return isDark ? AppColors.primaryDark : AppColors.primary;
      }
    }

    final Color fgColor = getFgColor();
    final Color bgColor = getBgColor();

    // Reusable Child containing icon + label or progress loader
    Widget buildChild() {
      return AnimatedSwitcher(
        duration: AppMotion.durationShort,
        child: isLoading
            ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2.0,
                  valueColor: AlwaysStoppedAnimation<Color>(fgColor),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 20, color: fgColor),
                    const SizedBox(width: AppSpacing.xs),
                  ],
                  Flexible(
                    child: Text(
                      text,
                      style: AppTypography.titleMedium.copyWith(
                        color: fgColor,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
      );
    }

    // Border details for outlined style
    final BorderSide borderSide = style == AppButtonStyle.outlined && isEnabled
        ? BorderSide(color: isDark ? AppColors.primaryDark : AppColors.primary, width: 1.5)
        : BorderSide.none;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: OutlinedButton(
        onPressed: isEnabled ? onPressed : null,
        style: OutlinedButton.styleFrom(
          backgroundColor: bgColor,
          foregroundColor: fgColor,
          side: borderSide,
          minimumSize: const Size(double.infinity, 52), // Baseline 52dp, but allows vertical expansion
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.sm, // Padding allows natural scaling with accessibility fonts
          ),
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.button,
          ),
        ),
        child: buildChild(),
      ),
    );
  }
}
