import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/admin_reports_provider.dart';
import '../../data/models/admin_reports_model.dart';
import '../widgets/admin_reports_circular_indicator.dart';
import '../../../../core/theme/tokens/app_spacing.dart';


class AdminReportsDetailsScreen extends ConsumerWidget {
  const AdminReportsDetailsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(adminReportsProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Report Details'),
      ),
      body: state.reportResult.when(
        data: (result) {
          if (result == null) {
            return const Center(child: Text('No report generated.'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildReportHeader(context, state.selectedType, result),
                const SizedBox(height: AppSpacing.lg),
                _buildMetricsSection(context, state.selectedType, result),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  'Specifications',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                _buildSpecificationsSection(context, state.selectedType, result),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Text(
              'Error loading report: $err',
              style: TextStyle(color: theme.colorScheme.error),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildReportHeader(BuildContext context, AdminReportType type, dynamic result) {
    final theme = Theme.of(context);
    String title = '';
    String subtitle = '';

    if (result is StudentAttendanceReportModel) {
      title = result.studentName;
      subtitle = 'Student | Reg No: ${result.registerNumber}';
    } else if (result is FacultyAttendanceReportModel) {
      title = result.facultyName;
      subtitle = 'Faculty member';
    } else if (result is SubjectAttendanceReportModel) {
      title = result.subjectName;
      subtitle = 'Subject | Code: ${result.subjectCode}';
    } else if (result is CourseAttendanceReportModel) {
      title = result.courseName;
      subtitle = 'Course details';
    } else if (result is DepartmentAttendanceReportModel) {
      title = result.departmentName;
      subtitle = 'Academic Department';
    } else if (result is AcademicYearAttendanceReportModel) {
      title = result.academicYearName;
      subtitle = 'Academic Year';
    } else if (result is DateRangeAttendanceReportModel) {
      title = 'Custom Date Range';
      subtitle = '${result.startDate} to ${result.endDate}';
    } else if (result is AttendanceSummaryModel) {
      title = 'Attendance Session';
      subtitle = 'Status: ${result.sessionStatus}';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.onSurface,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 2),
        Text(
          subtitle,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _buildMetricsSection(BuildContext context, AdminReportType type, dynamic result) {
    double percentage = 0.0;
    if (result is StudentAttendanceReportModel) {
      percentage = result.attendancePercentage;
    } else if (result is FacultyAttendanceReportModel) {
      percentage = result.averageAttendancePercentage;
    } else if (result is SubjectAttendanceReportModel) {
      percentage = result.attendancePercentage;
    } else if (result is CourseAttendanceReportModel) {
      percentage = result.averageAttendancePercentage;
    } else if (result is DepartmentAttendanceReportModel) {
      percentage = result.averageAttendancePercentage;
    } else if (result is AcademicYearAttendanceReportModel) {
      percentage = result.averageAttendancePercentage;
    } else if (result is DateRangeAttendanceReportModel) {
      percentage = result.averageAttendancePercentage;
    } else if (result is AttendanceSummaryModel) {
      percentage = result.attendancePercentage;
    }

    return Card(
      elevation: 0,
      color: Theme.of(context).colorScheme.primaryContainer.withOpacity(0.2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Row(
          children: [
            AdminReportsCircularIndicator(percentage: percentage, size: 100),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Performance',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.onPrimaryContainer,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    percentage >= 90.0
                        ? 'Excellent attendance record. Meets and exceeds requirements.'
                        : percentage >= 75.0
                            ? 'Good attendance standing. Within parameters.'
                            : 'Warning: Low attendance. Below 75% threshold.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onPrimaryContainer.withOpacity(0.8),
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecificationsSection(BuildContext context, AdminReportType type, dynamic result) {
    final List<Widget> details = [];

    Widget buildTile(String label, String value) {
      return Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontWeight: FontWeight.w500, color: Colors.grey)),
            Flexible(
              child: Text(
                value,
                style: const TextStyle(fontWeight: FontWeight.bold),
                textAlign: TextAlign.end,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      );
    }

    if (result is StudentAttendanceReportModel) {
      details.addAll([
        buildTile('Register Number', result.registerNumber),
        buildTile('Course', result.course),
        buildTile('Department', result.department),
        buildTile('Semester', result.semester),
        buildTile('Section', result.section),
        buildTile('Academic Year', result.academicYear),
        const Divider(height: AppSpacing.lg),
        buildTile('Total Sessions', result.totalClasses.toString()),
        buildTile('Present Classes', result.presentClasses.toString()),
        buildTile('Absent Classes', result.absentClasses.toString()),
        buildTile('Excused Classes', result.excusedClasses.toString()),
      ]);
    } else if (result is FacultyAttendanceReportModel) {
      details.addAll([
        buildTile('Conducted Sessions', result.totalSessions.toString()),
        buildTile('Tracked Students', result.totalStudents.toString()),
        buildTile('Assigned Subjects', result.totalSubjects.toString()),
      ]);
    } else if (result is SubjectAttendanceReportModel) {
      details.addAll([
        buildTile('Subject Code', result.subjectCode),
        buildTile('Subject Name', result.subjectName),
        buildTile('Assigned Faculty', result.facultyName),
        const Divider(height: AppSpacing.lg),
        buildTile('Total Sessions Conducted', result.totalClasses.toString()),
        buildTile('Present Classes', result.presentClasses.toString()),
        buildTile('Absent Classes', result.absentClasses.toString()),
      ]);
    } else if (result is CourseAttendanceReportModel) {
      details.addAll([
        buildTile('Total Students Enrolled', result.totalStudents.toString()),
        buildTile('Total Sessions Conducted', result.totalSessions.toString()),
      ]);
    } else if (result is DepartmentAttendanceReportModel) {
      details.addAll([
        buildTile('Total Courses Offered', result.totalCourses.toString()),
        buildTile('Total Enrolled Students', result.totalStudents.toString()),
        buildTile('Total Assigned Faculty', result.totalFaculty.toString()),
      ]);
    } else if (result is AcademicYearAttendanceReportModel) {
      details.addAll([
        buildTile('Total Conducted Sessions', result.totalSessions.toString()),
        buildTile('Total Tracked Students', result.totalStudents.toString()),
      ]);
    } else if (result is DateRangeAttendanceReportModel) {
      details.addAll([
        buildTile('Start Date', result.startDate),
        buildTile('End Date', result.endDate),
        const Divider(height: AppSpacing.lg),
        buildTile('Total Sessions Conducted', result.totalSessions.toString()),
        buildTile('Total Tracked Students', result.totalStudents.toString()),
      ]);
    } else if (result is AttendanceSummaryModel) {
      details.addAll([
        buildTile('Total Registered Students', result.totalStudents.toString()),
        buildTile('Present Students', result.presentStudents.toString()),
        buildTile('Absent Students', result.absentStudents.toString()),
        buildTile('Excused Students', result.excusedStudents.toString()),
      ]);
    }

    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: Theme.of(context).colorScheme.outlineVariant.withOpacity(0.4),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: details,
        ),
      ),
    );
  }
}
