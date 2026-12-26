import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/tokens/app_colors.dart';
import '../../../../core/theme/tokens/app_radius.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/cards/app_card.dart';
import '../providers/admin_course_provider.dart';
import '../widgets/admin_course_form.dart';
import '../widgets/admin_course_delete_dialog.dart';
import '../../data/models/admin_course_model.dart';

class AdminCourseDetailsScreen extends ConsumerWidget {
  final int courseId;

  const AdminCourseDetailsScreen({
    super.key,
    required this.courseId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final coursesAsync = ref.watch(adminCourseListProvider);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('COURSE DETAILS'),
      ),
      body: SafeArea(
        child: coursesAsync.when(
          data: (courses) {
            final course = courses.firstWhere(
              (c) => c.courseId == courseId,
              orElse: () => const AdminCourseModel(
                courseId: 0,
                courseName: '',
                courseCode: '',
                durationSemesters: 0,
                departmentId: 0,
                departmentName: '',
              ),
            );

            if (course.courseId == 0) {
              return const Center(child: Text('Course profile not found.'));
            }

            return _buildProfileContent(context, ref, course, theme, isDark);
          },
          error: (err, _) => Center(child: Text('Error loading profile: $err')),
          loading: () => const Center(child: CircularProgressIndicator()),
        ),
      ),
    );
  }

  Widget _buildProfileContent(
    BuildContext context,
    WidgetRef ref,
    AdminCourseModel course,
    ThemeData theme,
    bool isDark,
  ) {
    final initials = course.courseCode.isNotEmpty ? course.courseCode[0] : 'C';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header Card
          AppCard(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 36,
                    backgroundColor: isDark
                        ? AppColors.primaryDark.withValues(alpha: 0.15)
                        : AppColors.primary.withValues(alpha: 0.1),
                    child: Text(
                      initials.toUpperCase(),
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: isDark ? AppColors.primaryDark : AppColors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    course.courseName,
                    style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    'Code: ${course.courseCode}',
                    style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.outline),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // Specifications Card
          _buildInfoCard(
            theme,
            'Course Specifications',
            [
              _buildInfoRow('Course Name', course.courseName),
              _buildInfoRow('Course Code', course.courseCode),
              _buildInfoRow('Duration Semesters', '${course.durationSemesters} Semesters'),
              _buildInfoRow('Department', course.departmentName),
              _buildInfoRow('Course ID', course.courseId.toString()),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),

          // Actions
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _openEditForm(context, ref, course),
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('Edit'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                    shape: RoundedRectangleBorder(borderRadius: AppRadius.button),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _confirmDelete(context, ref, course),
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Delete'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.errorContainer,
                    foregroundColor: theme.colorScheme.onErrorContainer,
                    padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                    shape: RoundedRectangleBorder(borderRadius: AppRadius.button),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(ThemeData theme, String title, List<Widget> children) {
    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.primary,
                  ),
            ),
            const Divider(height: AppSpacing.lg),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  void _openEditForm(BuildContext context, WidgetRef ref, AdminCourseModel course) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AdminCourseForm(
          course: course,
          onSubmit: (payload) =>
              ref.read(adminCourseListProvider.notifier).updateCourse(course.courseId, payload),
        ),
      ),
    ).then((result) {
      if (result == true && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Course updated successfully.')),
        );
      }
    });
  }

  void _confirmDelete(BuildContext context, WidgetRef ref, AdminCourseModel course) {
    showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AdminCourseDeleteDialog(
        courseName: course.courseName,
        onDelete: () => ref.read(adminCourseListProvider.notifier).deleteCourse(course.courseId),
      ),
    ).then((deleted) {
      if (deleted == true && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Course deleted successfully.')),
        );
        Navigator.pop(context); // Go back to courses list
      }
    });
  }
}
