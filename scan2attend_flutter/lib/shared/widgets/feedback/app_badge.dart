import 'package:flutter/material.dart';
import '../../../core/theme/tokens/app_colors.dart';
import '../../../core/theme/tokens/app_radius.dart';
import '../../../core/theme/tokens/app_spacing.dart';
import '../../../core/theme/tokens/app_typography.dart';

enum AppStatusType {
  present,
  absent,
  excused,
  active,
  closed,
  pending,
  approved,
  lowAttendance
}

/// Reusable status badge component for SCAN2ATTEND.
/// Implements the tonal semantic badge system to ensure WCAG AA contrast compliance.
/// Always pairs a background color with a distinct icon and text.
class AppBadge extends StatelessWidget {
  final AppStatusType type;
  final String? customLabel;

  const AppBadge({
    super.key,
    required this.type,
    this.customLabel,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Resolvers for backgrounds, text colors, icons, and label names
    Color getBgColor() {
      if (isDark) {
        switch (type) {
          case AppStatusType.present:
            return AppColors.presentBgDark;
          case AppStatusType.absent:
            return AppColors.absentBgDark;
          case AppStatusType.excused:
            return AppColors.excusedBgDark;
          case AppStatusType.active:
            return AppColors.activeBgDark;
          case AppStatusType.closed:
            return AppColors.closedBgDark;
          case AppStatusType.pending:
            return AppColors.pendingBgDark;
          case AppStatusType.approved:
            return AppColors.approvedBgDark;
          case AppStatusType.lowAttendance:
            return AppColors.absentBgDark;
        }
      } else {
        switch (type) {
          case AppStatusType.present:
            return AppColors.presentBgLight;
          case AppStatusType.absent:
            return AppColors.absentBgLight;
          case AppStatusType.excused:
            return AppColors.excusedBgLight;
          case AppStatusType.active:
            return AppColors.activeBgLight;
          case AppStatusType.closed:
            return AppColors.closedBgLight;
          case AppStatusType.pending:
            return AppColors.pendingBgLight;
          case AppStatusType.approved:
            return AppColors.approvedBgLight;
          case AppStatusType.lowAttendance:
            return AppColors.absentBgLight;
        }
      }
    }

    Color getTextColor() {
      if (isDark) {
        switch (type) {
          case AppStatusType.present:
            return AppColors.presentTextDark;
          case AppStatusType.absent:
            return AppColors.absentTextDark;
          case AppStatusType.excused:
            return AppColors.excusedTextDark;
          case AppStatusType.active:
            return AppColors.activeTextDark;
          case AppStatusType.closed:
            return AppColors.closedTextDark;
          case AppStatusType.pending:
            return AppColors.pendingTextDark;
          case AppStatusType.approved:
            return AppColors.approvedTextDark;
          case AppStatusType.lowAttendance:
            return AppColors.absentTextDark;
        }
      } else {
        switch (type) {
          case AppStatusType.present:
            return AppColors.presentTextLight;
          case AppStatusType.absent:
            return AppColors.absentTextLight;
          case AppStatusType.excused:
            return AppColors.excusedTextLight;
          case AppStatusType.active:
            return AppColors.activeTextLight;
          case AppStatusType.closed:
            return AppColors.closedTextLight;
          case AppStatusType.pending:
            return AppColors.pendingTextLight;
          case AppStatusType.approved:
            return AppColors.approvedTextLight;
          case AppStatusType.lowAttendance:
            return AppColors.absentTextLight;
        }
      }
    }

    IconData getIcon() {
      switch (type) {
        case AppStatusType.present:
          return Icons.check_circle_outline;
        case AppStatusType.absent:
          return Icons.cancel_outlined;
        case AppStatusType.excused:
          return Icons.info_outline;
        case AppStatusType.active:
          return Icons.wifi_tethering;
        case AppStatusType.closed:
          return Icons.portable_wifi_off;
        case AppStatusType.pending:
          return Icons.pending_actions;
        case AppStatusType.approved:
          return Icons.verified;
        case AppStatusType.lowAttendance:
          return Icons.trending_down;
      }
    }

    String getLabel() {
      if (customLabel != null) return customLabel!;
      switch (type) {
        case AppStatusType.present:
          return 'Present';
        case AppStatusType.absent:
          return 'Absent';
        case AppStatusType.excused:
          return 'Excused';
        case AppStatusType.active:
          return 'Active';
        case AppStatusType.closed:
          return 'Closed';
        case AppStatusType.pending:
          return 'Pending';
        case AppStatusType.approved:
          return 'Approved';
        case AppStatusType.lowAttendance:
          return 'Low Attendance';
      }
    }

    final Color bgColor = getBgColor();
    final Color fgColor = getTextColor();
    final IconData statusIcon = getIcon();
    final String label = getLabel();

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs + 2.0,
        vertical: AppSpacing.xxs + 1.0,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: AppRadius.control,
        border: Border.all(color: fgColor.withValues(alpha: 0.15), width: 1.0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(statusIcon, size: 14, color: fgColor),
          const SizedBox(width: AppSpacing.xxs + 1.0),
          Text(
            label,
            style: AppTypography.labelSmall.copyWith(
              color: fgColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
