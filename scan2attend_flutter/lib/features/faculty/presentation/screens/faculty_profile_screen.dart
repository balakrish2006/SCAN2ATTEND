import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/tokens/app_colors.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/buttons/app_button.dart';
import '../../../../shared/widgets/cards/app_card.dart';
import '../../../auth/presentation/providers/auth_notifier.dart';
import '../providers/faculty_dashboard_provider.dart';
import '../../data/models/faculty_dashboard_model.dart';

class FacultyProfileScreen extends ConsumerWidget {
  const FacultyProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboardState = ref.watch(facultyDashboardProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Faculty Profile'),
      ),
      body: dashboardState.when(
        data: (dashboard) => _buildProfileContent(context, ref, dashboard.profile, isDark),
        error: (err, _) => _buildErrorState(context, ref, err.toString()),
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
      ),
    );
  }

  Widget _buildProfileContent(
    BuildContext context,
    WidgetRef ref,
    FacultyProfileSummaryModel profile,
    bool isDark,
  ) {
    final initials = profile.facultyName.isNotEmpty
        ? profile.facultyName
            .trim()
            .split(' ')
            .map((e) => e.isNotEmpty ? e[0] : '')
            .take(2)
            .join()
            .toUpperCase()
        : 'F';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        children: [
          // Large Avatar Header
          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: isDark ? AppColors.primaryDark.withValues(alpha: 0.2) : AppColors.primary.withValues(alpha: 0.1),
                  child: Text(
                    initials,
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w900,
                      color: isDark ? AppColors.primaryDark : AppColors.primary,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  profile.facultyName,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  profile.designation,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Theme.of(context).colorScheme.outline,
                      ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),

          // Detail list
          AppCard(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  _buildDetailRow(context, Icons.badge_outlined, 'Employee ID', profile.employeeId),
                  const Divider(height: AppSpacing.lg),
                  _buildDetailRow(context, Icons.business_outlined, 'Department', profile.departmentName),
                  const Divider(height: AppSpacing.lg),
                  _buildDetailRow(context, Icons.email_outlined, 'Email Address', profile.email),
                  if (profile.phoneNumber != null && profile.phoneNumber!.isNotEmpty) ...[
                    const Divider(height: AppSpacing.lg),
                    _buildDetailRow(context, Icons.phone_outlined, 'Phone Number', profile.phoneNumber!),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),

          // Sign out button
          SizedBox(
            width: double.infinity,
            child: AppButton(
              text: 'Sign Out',
              onPressed: () {
                ref.read(authNotifierProvider.notifier).logout();
              },
              style: AppButtonStyle.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(BuildContext context, IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.outline,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildErrorState(BuildContext context, WidgetRef ref, String error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, color: Theme.of(context).colorScheme.error, size: 48),
            const SizedBox(height: AppSpacing.md),
            const Text(
              'Failed to load profile',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              error,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              text: 'Retry',
              onPressed: () => ref.read(facultyDashboardProvider.notifier).fetchDashboard(),
              style: AppButtonStyle.primary,
            ),
          ],
        ),
      ),
    );
  }
}
