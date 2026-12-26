import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/buttons/app_button.dart';
import '../../../../shared/widgets/cards/app_card.dart';
import '../../../../shared/widgets/layout/app_section_header.dart';
import '../../../auth/presentation/providers/auth_notifier.dart';
import '../providers/admin_dashboard_provider.dart';

class AdminSettingsScreen extends ConsumerWidget {
  const AdminSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboardState = ref.watch(adminDashboardProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('System Settings'),
      ),
      body: dashboardState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Failed to load settings',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(err.toString(), style: const TextStyle(color: Colors.grey)),
              const SizedBox(height: AppSpacing.md),
              AppButton(
                text: 'Retry',
                onPressed: () {
                  ref.read(adminDashboardProvider.notifier).fetchDashboard();
                },
              ),
            ],
          ),
        ),
        data: (dashboard) => SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Application Information
              const AppSectionHeader(title: 'Application Information'),
              const SizedBox(height: AppSpacing.sm),
              AppCard(
                child: Column(
                  children: [
                    _buildSettingRow(context, 'Application Name', 'SCAN2ATTEND'),
                    const Divider(height: AppSpacing.lg),
                    _buildSettingRow(
                      context,
                      'App Version',
                      dashboard.systemInfo.appVersion,
                    ),
                    const Divider(height: AppSpacing.lg),
                    _buildSettingRow(context, 'Environment', 'Development'),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),

              // 2. Academic Configuration
              const AppSectionHeader(title: 'Academic Configuration'),
              const SizedBox(height: AppSpacing.sm),
              AppCard(
                child: Column(
                  children: [
                    _buildSettingRow(
                      context,
                      'Current Academic Year',
                      dashboard.systemInfo.currentAcademicYear,
                    ),
                    const Divider(height: AppSpacing.lg),
                    _buildSettingRow(
                      context,
                      'Current Semester',
                      dashboard.systemInfo.currentSemester,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),

              // 3. Attendance Information
              const AppSectionHeader(title: 'Attendance Configuration'),
              const SizedBox(height: AppSpacing.sm),
              AppCard(
                child: Column(
                  children: [
                    _buildSettingRow(context, 'Attendance Threshold', '75% (Read-only)'),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),

              // 4. Server / Connection Status
              const AppSectionHeader(title: 'Server & Connection Status'),
              const SizedBox(height: AppSpacing.sm),
              AppCard(
                child: Column(
                  children: [
                    _buildSettingRow(
                      context,
                      'Database Status',
                      dashboard.systemInfo.databaseConnectivity ? 'Connected' : 'Disconnected',
                      valueColor: dashboard.systemInfo.databaseConnectivity ? Colors.green : Colors.red,
                    ),
                    const Divider(height: AppSpacing.lg),
                    _buildSettingRow(context, 'API Base URL', ApiConstants.baseUrl),
                    const Divider(height: AppSpacing.lg),
                    _buildSettingRow(
                      context,
                      'Server Time',
                      dashboard.systemInfo.serverTime,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),

              // 5. Current Session
              const AppSectionHeader(title: 'Current Session'),
              const SizedBox(height: AppSpacing.sm),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSettingRow(context, 'Admin Name', dashboard.profile.adminName),
                    const Divider(height: AppSpacing.lg),
                    _buildSettingRow(context, 'Email', dashboard.profile.email),
                    const Divider(height: AppSpacing.lg),
                    _buildSettingRow(context, 'Role', dashboard.profile.role),
                    const SizedBox(height: AppSpacing.lg),
                    SizedBox(
                      width: double.infinity,
                      child: AppButton(
                        text: 'Logout',
                        onPressed: () {
                          ref.read(authNotifierProvider.notifier).logout();
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingRow(
    BuildContext context,
    String label,
    String value, {
    Color? valueColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
        ),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: valueColor ?? Theme.of(context).colorScheme.outline,
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),
      ],
    );
  }
}
