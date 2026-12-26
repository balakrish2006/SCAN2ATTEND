import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/tokens/app_colors.dart';
import '../../../../core/theme/tokens/app_radius.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/cards/app_card.dart';
import '../../../../shared/widgets/feedback/app_badge.dart';
import '../providers/admin_academic_year_provider.dart';
import '../widgets/admin_academic_year_form.dart';
import '../widgets/admin_academic_year_delete_dialog.dart';
import '../../data/models/admin_academic_year_model.dart';

class AdminAcademicYearDetailsScreen extends ConsumerWidget {
  final int academicYearId;

  const AdminAcademicYearDetailsScreen({
    super.key,
    required this.academicYearId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final academicYearsAsync = ref.watch(adminAcademicYearListProvider);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('ACADEMIC YEAR PROFILE'),
      ),
      body: SafeArea(
        child: academicYearsAsync.when(
          data: (years) {
            final year = years.firstWhere(
              (y) => y.academicYearId == academicYearId,
              orElse: () => const AdminAcademicYearModel(
                academicYearId: 0,
                startYear: 0,
                endYear: 0,
                label: '',
                isCurrent: false,
              ),
            );

            if (year.academicYearId == 0) {
              return const Center(child: Text('Academic Year profile not found.'));
            }

            return _buildProfileContent(context, ref, year, theme, isDark);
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
    AdminAcademicYearModel academicYear,
    ThemeData theme,
    bool isDark,
  ) {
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
                    child: Icon(
                      Icons.calendar_today,
                      size: 32,
                      color: isDark ? AppColors.primaryDark : AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    academicYear.label,
                    style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  if (academicYear.isCurrent)
                    const AppBadge(
                      type: AppStatusType.present,
                      customLabel: 'Current',
                    )
                  else
                    const AppBadge(
                      type: AppStatusType.closed,
                      customLabel: 'Inactive',
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // Specifications Card
          _buildInfoCard(
            theme,
            'Academic Year Specifications',
            [
              _buildInfoRow('Label', academicYear.label),
              _buildInfoRow('Start Year', academicYear.startYear.toString()),
              _buildInfoRow('End Year', academicYear.endYear.toString()),
              _buildInfoRow('Academic Year ID', academicYear.academicYearId.toString()),
              _buildInfoRow('Is Current', academicYear.isCurrent ? 'Yes' : 'No'),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),

          // Actions
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _openEditForm(context, ref, academicYear),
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
                  onPressed: () => _confirmDelete(context, ref, academicYear),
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

  void _openEditForm(BuildContext context, WidgetRef ref, AdminAcademicYearModel academicYear) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AdminAcademicYearForm(
          academicYear: academicYear,
          onSubmit: (payload) =>
              ref.read(adminAcademicYearListProvider.notifier).updateAcademicYear(academicYear.academicYearId, payload),
        ),
      ),
    ).then((result) {
      if (result == true && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Academic Year updated successfully.')),
        );
      }
    });
  }

  void _confirmDelete(BuildContext context, WidgetRef ref, AdminAcademicYearModel academicYear) {
    showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AdminAcademicYearDeleteDialog(
        label: academicYear.label,
        onDelete: () => ref.read(adminAcademicYearListProvider.notifier).deleteAcademicYear(academicYear.academicYearId),
      ),
    ).then((deleted) {
      if (deleted == true && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Academic Year deleted successfully.')),
        );
        Navigator.pop(context); // Go back to management screen
      }
    });
  }
}
