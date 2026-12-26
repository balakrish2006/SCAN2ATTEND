import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/route_names.dart';
import '../../../../core/theme/tokens/app_spacing.dart';
import '../../../../shared/widgets/buttons/app_button.dart';
import '../providers/admin_reports_provider.dart';
import '../widgets/admin_reports_filter_widget.dart';

class AdminReportsScreen extends ConsumerStatefulWidget {
  const AdminReportsScreen({super.key});

  @override
  ConsumerState<AdminReportsScreen> createState() => _AdminReportsScreenState();
}

class _AdminReportsScreenState extends ConsumerState<AdminReportsScreen> {
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(adminReportsProvider);
    final notifier = ref.read(adminReportsProvider.notifier);
    final theme = Theme.of(context);

    // Listen to report generation success to navigate to details
    ref.listen<AdminReportsState>(adminReportsProvider, (previous, next) {
      next.reportResult.whenOrNull(
        data: (result) {
          if (result != null && previous?.reportResult.isLoading == true) {
            context.push(RoutePaths.adminReportDetails);
          }
        },
        error: (err, _) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(err.toString().replaceAll('Exception: ', '')),
              backgroundColor: theme.colorScheme.error,
            ),
          );
        },
      );
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance Reports'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select Report Type',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            DropdownButtonFormField<AdminReportType>(
              initialValue: state.selectedType,
              items: const [
                DropdownMenuItem(
                  value: AdminReportType.department,
                  child: Text('Department-wise Report'),
                ),
                DropdownMenuItem(
                  value: AdminReportType.course,
                  child: Text('Course-wise Report'),
                ),
                DropdownMenuItem(
                  value: AdminReportType.subject,
                  child: Text('Subject-wise Report'),
                ),
                DropdownMenuItem(
                  value: AdminReportType.faculty,
                  child: Text('Faculty-wise Report'),
                ),
                DropdownMenuItem(
                  value: AdminReportType.student,
                  child: Text('Student-wise Report'),
                ),
                DropdownMenuItem(
                  value: AdminReportType.academicYear,
                  child: Text('Academic Year Report'),
                ),
                DropdownMenuItem(
                  value: AdminReportType.sessionSummary,
                  child: Text('Attendance Session Report'),
                ),
                DropdownMenuItem(
                  value: AdminReportType.dateRange,
                  child: Text('Date Range Report'),
                ),
              ],
              onChanged: (type) {
                if (type != null) {
                  notifier.setReportType(type);
                }
              },
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'Filters',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            const Card(
              elevation: 0,
              color: Colors.transparent,
              child: AdminReportsFilterWidget(),
            ),
            const SizedBox(height: AppSpacing.xl),
            SizedBox(
              width: double.infinity,
              child: state.reportResult.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : AppButton(
                      text: 'Generate Report',
                      onPressed: notifier.generateReport,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
