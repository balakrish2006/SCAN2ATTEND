import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../providers/admin_reports_provider.dart';
import '../providers/admin_department_provider.dart';
import '../providers/admin_course_provider.dart';
import '../providers/admin_subject_provider.dart';
import '../providers/admin_academic_year_provider.dart';
import '../providers/admin_faculty_provider.dart';
import '../providers/admin_student_provider.dart';
import '../../../../core/theme/tokens/app_spacing.dart';

class AdminReportsFilterWidget extends ConsumerWidget {
  const AdminReportsFilterWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(adminReportsProvider);
    final notifier = ref.read(adminReportsProvider.notifier);

    switch (state.selectedType) {
      case AdminReportType.student:
        final listAsync = ref.watch(adminStudentListProvider);
        return listAsync.when(
          data: (students) => _buildDropdown<int>(
            label: 'Select Student',
            value: state.selectedId,
            items: students.map((s) {
              return DropdownMenuItem<int>(
                value: s.studentId,
                child: Text(
                  '${s.firstName} ${s.lastName} (${s.registerNumber})',
                  overflow: TextOverflow.ellipsis,
                ),
              );
            }).toList(),
            onChanged: notifier.setSelectedId,
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => Text('Error loading students: $err'),
        );

      case AdminReportType.faculty:
        final listAsync = ref.watch(adminFacultyListProvider);
        return listAsync.when(
          data: (faculties) => _buildDropdown<int>(
            label: 'Select Faculty',
            value: state.selectedId,
            items: faculties.map((f) {
              return DropdownMenuItem<int>(
                value: f.facultyId,
                child: Text(
                  '${f.firstName} ${f.lastName} (${f.employeeId})',
                  overflow: TextOverflow.ellipsis,
                ),
              );
            }).toList(),
            onChanged: notifier.setSelectedId,
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => Text('Error loading faculty: $err'),
        );

      case AdminReportType.subject:
        final listAsync = ref.watch(adminSubjectListProvider);
        return listAsync.when(
          data: (subjects) => _buildDropdown<int>(
            label: 'Select Subject',
            value: state.selectedId,
            items: subjects.map((sub) {
              return DropdownMenuItem<int>(
                value: sub.subjectId,
                child: Text(
                  '${sub.subjectCode} - ${sub.subjectName}',
                  overflow: TextOverflow.ellipsis,
                ),
              );
            }).toList(),
            onChanged: notifier.setSelectedId,
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => Text('Error loading subjects: $err'),
        );

      case AdminReportType.course:
        final listAsync = ref.watch(adminCourseListProvider);
        return listAsync.when(
          data: (courses) => _buildDropdown<int>(
            label: 'Select Course',
            value: state.selectedId,
            items: courses.map((c) {
              return DropdownMenuItem<int>(
                value: c.courseId,
                child: Text(
                  '${c.courseCode} - ${c.courseName}',
                  overflow: TextOverflow.ellipsis,
                ),
              );
            }).toList(),
            onChanged: notifier.setSelectedId,
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => Text('Error loading courses: $err'),
        );

      case AdminReportType.department:
        final listAsync = ref.watch(adminDepartmentListProvider);
        return listAsync.when(
          data: (departments) => _buildDropdown<int>(
            label: 'Select Department',
            value: state.selectedId,
            items: departments.map((d) {
              return DropdownMenuItem<int>(
                value: d.departmentId,
                child: Text(
                  '${d.departmentCode} - ${d.departmentName}',
                  overflow: TextOverflow.ellipsis,
                ),
              );
            }).toList(),
            onChanged: notifier.setSelectedId,
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => Text('Error loading departments: $err'),
        );

      case AdminReportType.academicYear:
        final listAsync = ref.watch(adminAcademicYearListProvider);
        return listAsync.when(
          data: (years) => _buildDropdown<int>(
            label: 'Select Academic Year',
            value: state.selectedId,
            items: years.map((y) {
              return DropdownMenuItem<int>(
                value: y.academicYearId,
                child: Text(
                  y.label,
                  overflow: TextOverflow.ellipsis,
                ),
              );
            }).toList(),
            onChanged: notifier.setSelectedId,
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => Text('Error loading academic years: $err'),
        );

      case AdminReportType.sessionSummary:
        final yearsAsync = ref.watch(adminAcademicYearListProvider);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            yearsAsync.when(
              data: (years) => _buildDropdown<int>(
                label: 'Step 1: Select Academic Year',
                value: null, // Keep this separate to trigger sessions fetch
                items: years.map((y) {
                  return DropdownMenuItem<int>(
                    value: y.academicYearId,
                    child: Text(y.label),
                  );
                }).toList(),
                onChanged: (ayId) {
                  if (ayId != null) {
                    notifier.setSelectedId(null); // Clear selected session ID
                    notifier.fetchSessionsForAcademicYear(ayId);
                  }
                },
              ),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) => Text('Error loading academic years: $err'),
            ),
            const SizedBox(height: AppSpacing.md),
            state.sessions.when(
              data: (sessionsList) {
                if (sessionsList.isEmpty) {
                  return const Text('No attendance sessions found for the chosen year.');
                }
                return _buildDropdown<int>(
                  label: 'Step 2: Select Session',
                  value: state.selectedId,
                  items: sessionsList.map((s) {
                    return DropdownMenuItem<int>(
                      value: s.sessionId,
                      child: Text(
                        'ID ${s.sessionId} - ${s.subjectName} (${s.sessionDate})',
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  }).toList(),
                  onChanged: notifier.setSelectedId,
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) => Text('Error loading sessions: $err'),
            ),
          ],
        );

      case AdminReportType.dateRange:
        return _buildDateRangeSelector(context, state, notifier);
    }
  }

  Widget _buildDropdown<T>({
    required String label,
    required T? value,
    required List<DropdownMenuItem<T>> items,
    required ValueChanged<T?> onChanged,
  }) {
    return DropdownButtonFormField<T>(
      value: value,
      items: items,
      onChanged: onChanged,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      ),
    );
  }

  Widget _buildDateRangeSelector(BuildContext context, AdminReportsState state, AdminReports notifier) {

    final formatter = DateFormat('yyyy-MM-dd');
    final startStr = state.startDate != null ? formatter.format(state.startDate!) : 'Select Start Date';
    final endStr = state.endDate != null ? formatter.format(state.endDate!) : 'Select End Date';

    Future<void> selectDate(BuildContext ctx, bool isStart) async {
      final DateTime? picked = await showDatePicker(
        context: ctx,
        initialDate: DateTime.now(),
        firstDate: DateTime(2020),
        lastDate: DateTime.now(),
      );
      if (picked != null) {
        if (isStart) {
          notifier.setDateRange(picked, state.endDate);
        } else {
          notifier.setDateRange(state.startDate, picked);
        }
      }
    }

    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () => selectDate(context, true),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: Text(
              startStr,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: OutlinedButton(
            onPressed: () => selectDate(context, false),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: Text(
              endStr,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
        ),
      ],
    );
  }
}
