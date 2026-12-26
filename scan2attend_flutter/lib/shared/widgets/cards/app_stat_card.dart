import 'package:flutter/material.dart';
import '../../../core/theme/tokens/app_colors.dart';
import '../../../core/theme/tokens/app_spacing.dart';
import '../../../core/theme/tokens/app_typography.dart';
import 'app_card.dart';

/// Reusable statistics card component for SCAN2ATTEND.
/// Displays a title, prominent value, optional icon,
/// and optional supporting description.
class AppStatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData? icon;
  final String? subtext;
  final Color? iconColor;

  const AppStatCard({
    super.key,
    required this.title,
    required this.value,
    this.icon,
    this.subtext,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final fallbackIconColor =
        iconColor ?? (isDark ? AppColors.primaryDark : AppColors.primary);

    Widget buildIcon() {
      if (icon == null) {
        return const SizedBox.shrink();
      }

      return Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: isDark
              ? const Color(0xFF283593).withValues(alpha: 0.4)
              : AppColors.activeBgLight,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: 20,
          color: fallbackIconColor,
        ),
      );
    }

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: AppTypography.labelMedium.copyWith(
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (icon != null) ...[
                const SizedBox(width: AppSpacing.xs),
                buildIcon(),
              ],
            ],
          ),

          const SizedBox(height: 4),

          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              maxLines: 1,
              style: AppTypography.displayLarge.copyWith(
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight,
                fontSize: 26,
              ),
            ),
          ),

          if (subtext != null && subtext!.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              subtext!,
              style: AppTypography.labelSmall.copyWith(
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ],
      ),
    );
  }
}