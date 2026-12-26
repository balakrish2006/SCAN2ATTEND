import 'package:flutter/material.dart';
import '../../../core/theme/tokens/app_radius.dart';
import '../../../core/theme/tokens/app_spacing.dart';

/// Reusable card component for SCAN2ATTEND.
/// Uses Material 3 tonal surface colors and inherits global card shape borders.
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final Color? backgroundColor;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cardBgColor = backgroundColor ?? theme.colorScheme.surfaceContainer;

    Widget cardContent = Padding(
      padding: padding ?? const EdgeInsets.all(AppSpacing.md),
      child: child,
    );

    if (onTap != null) {
      cardContent = InkWell(
        onTap: onTap,
        borderRadius: AppRadius.card,
        child: cardContent,
      );
    }

    return Card(
      color: cardBgColor,
      margin: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: cardContent,
    );
  }
}
