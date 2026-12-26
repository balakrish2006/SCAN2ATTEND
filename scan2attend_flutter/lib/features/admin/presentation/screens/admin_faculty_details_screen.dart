import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/tokens/app_colors.dart';
import '../../../../core/theme/tokens/app_radius.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/cards/app_card.dart';
import '../providers/admin_faculty_provider.dart';
import '../widgets/admin_faculty_form.dart';
import '../widgets/admin_faculty_delete_dialog.dart';
import '../../data/models/admin_faculty_model.dart';

class AdminFacultyDetailsScreen extends ConsumerWidget {
  final int facultyId;

  const AdminFacultyDetailsScreen({
    super.key,
    required this.facultyId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final facultyAsync = ref.watch(adminFacultyListProvider);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('FACULTY PROFILE'),
      ),
      body: SafeArea(
        child: facultyAsync.when(
          data: (facultyList) {
            final faculty = facultyList.firstWhere(
              (f) => f.facultyId == facultyId,
              orElse: () => const AdminFacultyModel(
                facultyId: 0,
                userId: 0,
                employeeId: '',
                departmentId: 0,
                departmentCode: '',
                email: '',
                firstName: '',
                lastName: '',
              ),
            );

            if (faculty.facultyId == 0) {
              return const Center(child: Text('Faculty profile not found.'));
            }

            return _buildProfileContent(context, ref, faculty, theme, isDark);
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
    AdminFacultyModel faculty,
    ThemeData theme,
    bool isDark,
  ) {
    final initials = (faculty.firstName.isNotEmpty ? faculty.firstName[0] : '') +
        (faculty.lastName.isNotEmpty ? faculty.lastName[0] : '');

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header Summary Card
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
                    '${faculty.firstName} ${faculty.lastName}',
                    style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    faculty.email,
                    style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.outline),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // Personal Details Card
          _buildInfoCard(
            theme,
            'Personal Details',
            [
              _buildInfoRow('First Name', faculty.firstName),
              _buildInfoRow('Last Name', faculty.lastName),
              _buildInfoRow('User ID', faculty.userId.toString()),
              _buildInfoRow('Faculty ID', faculty.facultyId.toString()),
            ],
          ),
          const SizedBox(height: AppSpacing.md),

          // Professional Details Card
          _buildInfoCard(
            theme,
            'Professional Details',
            [
              _buildInfoRow('Employee ID', faculty.employeeId),
              _buildInfoRow('Department Code', faculty.departmentCode),
              _buildInfoRow('Department ID', faculty.departmentId.toString()),
              _buildInfoRow('Designation', faculty.designation ?? 'Not specified'),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),

          // Actions Buttons Row
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _openEditForm(context, ref, faculty),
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
                  onPressed: () => _confirmDelete(context, ref, faculty),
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

  void _openEditForm(BuildContext context, WidgetRef ref, AdminFacultyModel faculty) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AdminFacultyForm(
          faculty: faculty,
          onSubmit: (payload) =>
              ref.read(adminFacultyListProvider.notifier).updateFaculty(faculty.facultyId, payload),
        ),
      ),
    ).then((result) {
      if (result == true && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Faculty updated successfully.')),
        );
      }
    });
  }

  void _confirmDelete(BuildContext context, WidgetRef ref, AdminFacultyModel faculty) {
    showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AdminFacultyDeleteDialog(
        facultyName: '${faculty.firstName} ${faculty.lastName}',
        onDelete: () => ref.read(adminFacultyListProvider.notifier).deleteFaculty(faculty.facultyId),
      ),
    ).then((deleted) {
      if (deleted == true && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Faculty deleted successfully.')),
        );
        Navigator.pop(context); // Go back to faculty list
      }
    });
  }
}
