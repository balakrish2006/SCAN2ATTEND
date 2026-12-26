import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/tokens/app_colors.dart';
import '../../../../core/theme/tokens/app_radius.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/cards/app_card.dart';
import '../providers/admin_subject_provider.dart';
import '../widgets/admin_subject_form.dart';
import '../widgets/admin_subject_delete_dialog.dart';
import '../../data/models/admin_subject_model.dart';

class AdminSubjectDetailsScreen extends ConsumerWidget {
  final int subjectId;

  const AdminSubjectDetailsScreen({
    super.key,
    required this.subjectId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final subjectsAsync = ref.watch(adminSubjectListProvider);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('SUBJECT DETAILS'),
      ),
      body: SafeArea(
        child: subjectsAsync.when(
          data: (subjects) {
            final subject = subjects.firstWhere(
              (s) => s.subjectId == subjectId,
              orElse: () => const AdminSubjectModel(
                subjectId: 0,
                courseId: 0,
                courseCode: '',
                subjectName: '',
                subjectCode: '',
                semesterId: 0,
                semesterNumber: 0,
              ),
            );

            if (subject.subjectId == 0) {
              return const Center(child: Text('Subject syllabus profile not found.'));
            }

            return _buildProfileContent(context, ref, subject, theme, isDark);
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
    AdminSubjectModel subject,
    ThemeData theme,
    bool isDark,
  ) {
    final initials = subject.subjectCode.isNotEmpty ? subject.subjectCode[0] : 'S';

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
                    subject.subjectName,
                    style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    'Code: ${subject.subjectCode}',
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
            'Subject Specifications',
            [
              _buildInfoRow('Subject Name', subject.subjectName),
              _buildInfoRow('Subject Code', subject.subjectCode),
              _buildInfoRow('Course Code', subject.courseCode),
              _buildInfoRow('Semester Number', 'Semester ${subject.semesterNumber}'),
              _buildInfoRow('Subject ID', subject.subjectId.toString()),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),

          // Actions
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _openEditForm(context, ref, subject),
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
                  onPressed: () => _confirmDelete(context, ref, subject),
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

  void _openEditForm(BuildContext context, WidgetRef ref, AdminSubjectModel subject) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AdminSubjectForm(
          subject: subject,
          onSubmit: (payload) =>
              ref.read(adminSubjectListProvider.notifier).updateSubject(subject.subjectId, payload),
        ),
      ),
    ).then((result) {
      if (result == true && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Subject updated successfully.')),
        );
      }
    });
  }

  void _confirmDelete(BuildContext context, WidgetRef ref, AdminSubjectModel subject) {
    showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AdminSubjectDeleteDialog(
        subjectName: subject.subjectName,
        onDelete: () => ref.read(adminSubjectListProvider.notifier).deleteSubject(subject.subjectId),
      ),
    ).then((deleted) {
      if (deleted == true && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Subject deleted successfully.')),
        );
        Navigator.pop(context); // Go back to list
      }
    });
  }
}
