import 'package:flutter/material.dart';
import '../../../../core/theme/tokens/app_colors.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/cards/app_card.dart';
import '../../../../shared/widgets/feedback/app_badge.dart';
import '../../data/models/admin_course_model.dart';

class AdminCourseCard extends StatelessWidget {
  final AdminCourseModel course;
  final VoidCallback onTap;

  const AdminCourseCard({
    super.key,
    required this.course,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return AppCard(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.sm),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: isDark
                  ? AppColors.primaryDark.withValues(alpha: 0.15)
                  : AppColors.primary.withValues(alpha: 0.1),
              child: Text(
                course.courseCode.isNotEmpty ? course.courseCode[0].toUpperCase() : 'C',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isDark ? AppColors.primaryDark : AppColors.primary,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    course.courseName,
                    style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Code: ${course.courseCode}  •  Semesters: ${course.durationSemesters}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.outline,
                        ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Dept: ${course.departmentName}',
                    style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.outline,
                        ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            AppBadge(
              type: AppStatusType.present,
              customLabel: course.courseCode,
            ),
          ],
        ),
      ),
    );
  }
}
