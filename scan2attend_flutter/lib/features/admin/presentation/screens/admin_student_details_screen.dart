import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/tokens/app_colors.dart';
import '../../../../core/theme/tokens/app_radius.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/cards/app_card.dart';
import '../providers/admin_student_provider.dart';
import '../widgets/admin_student_form.dart';
import '../widgets/admin_student_delete_dialog.dart';
import '../../data/models/admin_student_model.dart';

class AdminStudentDetailsScreen extends ConsumerWidget {
  final int studentId;

  const AdminStudentDetailsScreen({
    super.key,
    required this.studentId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final studentsAsync = ref.watch(adminStudentListProvider);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('STUDENT PROFILE'),
      ),
      body: SafeArea(
        child: studentsAsync.when(
          data: (students) {
            final student = students.firstWhere(
              (s) => s.studentId == studentId,
              orElse: () => const AdminStudentModel(
                studentId: 0,
                userId: 0,
                registerNumber: '',
                courseId: 0,
                courseCode: '',
                email: '',
                firstName: '',
                lastName: '',
              ),
            );

            if (student.studentId == 0) {
              return const Center(child: Text('Student profile not found.'));
            }

            return _buildProfileContent(context, ref, student, theme, isDark);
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
    AdminStudentModel student,
    ThemeData theme,
    bool isDark,
  ) {
    final initials = (student.firstName.isNotEmpty ? student.firstName[0] : '') +
        (student.lastName.isNotEmpty ? student.lastName[0] : '');

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 1. Header Card (Initials avatar + Profile identifiers)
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
                    '${student.firstName} ${student.lastName}',
                    style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    student.email,
                    style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.outline),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // 2. Personal Information Card
          _buildInfoCard(
            theme,
            'Personal Details',
            [
              _buildInfoRow('First Name', student.firstName),
              _buildInfoRow('Last Name', student.lastName),
              _buildInfoRow('User ID', student.userId.toString()),
              _buildInfoRow('Student ID', student.studentId.toString()),
            ],
          ),
          const SizedBox(height: AppSpacing.md),

          // 3. Academic Details Card
          _buildInfoCard(
            theme,
            'Academic Details',
            [
              _buildInfoRow('Register Number', student.registerNumber),
              _buildInfoRow('Course Code', student.courseCode),
              _buildInfoRow('Course ID', student.courseId.toString()),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),

          // 4. Action Buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _openEditForm(context, ref, student),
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
                  onPressed: () => _confirmDelete(context, ref, student),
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
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  void _openEditForm(BuildContext context, WidgetRef ref, AdminStudentModel student) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AdminStudentForm(
          student: student,
          onSubmit: (payload) =>
              ref.read(adminStudentListProvider.notifier).updateStudent(student.studentId, payload),
        ),
      ),
    ).then((result) {
      if (result == true && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Student updated successfully.')),
        );
      }
    });
  }

  void _confirmDelete(BuildContext context, WidgetRef ref, AdminStudentModel student) {
    showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AdminStudentDeleteDialog(
        studentName: '${student.firstName} ${student.lastName}',
        onDelete: () => ref.read(adminStudentListProvider.notifier).deleteStudent(student.studentId),
      ),
    ).then((deleted) {
      if (deleted == true && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Student deleted successfully.')),
        );
        Navigator.pop(context); // Go back to student list
      }
    });
  }
}
