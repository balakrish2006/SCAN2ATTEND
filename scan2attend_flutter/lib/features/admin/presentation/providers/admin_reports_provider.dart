import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:intl/intl.dart';
import '../../data/models/admin_reports_model.dart';
import '../../data/repositories/admin_reports_repository_impl.dart';

part 'admin_reports_provider.freezed.dart';
part 'admin_reports_provider.g.dart';

enum AdminReportType {
  student,
  faculty,
  subject,
  course,
  department,
  academicYear,
  dateRange,
  sessionSummary,
}

@freezed
class AdminReportsState with _$AdminReportsState {
  const factory AdminReportsState({
    @Default(AdminReportType.department) AdminReportType selectedType,
    int? selectedId,
    DateTime? startDate,
    DateTime? endDate,
    @Default(AsyncValue.data(null)) AsyncValue<dynamic> reportResult,
    @Default(AsyncValue.data([])) AsyncValue<List<AttendanceSessionResponseModel>> sessions,
  }) = _AdminReportsState;
}

@riverpod
class AdminReports extends _$AdminReports {
  @override
  AdminReportsState build() {
    return const AdminReportsState();
  }

  void setReportType(AdminReportType type) {
    state = state.copyWith(
      selectedType: type,
      selectedId: null,
      reportResult: const AsyncValue.data(null),
    );
  }

  void setSelectedId(int? id) {
    state = state.copyWith(
      selectedId: id,
      reportResult: const AsyncValue.data(null),
    );

    // If type is sessionSummary and we select Academic Year, fetch its sessions!
    if (state.selectedType == AdminReportType.sessionSummary && id != null) {
      fetchSessionsForAcademicYear(id);
    }
  }

  void setDateRange(DateTime? start, DateTime? end) {
    state = state.copyWith(
      startDate: start,
      endDate: end,
      reportResult: const AsyncValue.data(null),
    );
  }

  Future<void> fetchSessionsForAcademicYear(int academicYearId) async {
    state = state.copyWith(sessions: const AsyncValue.loading());
    try {
      final repository = ref.read(adminReportsRepositoryProvider);
      final list = await repository.getSessionsByAcademicYear(academicYearId);
      state = state.copyWith(sessions: AsyncValue.data(list));
    } catch (e, stack) {
      state = state.copyWith(sessions: AsyncValue.error(e, stack));
    }
  }

  Future<void> generateReport() async {
    final type = state.selectedType;
    final repository = ref.read(adminReportsRepositoryProvider);

    // Validations
    if (type == AdminReportType.dateRange) {
      final start = state.startDate;
      final end = state.endDate;
      if (start == null || end == null) {
        state = state.copyWith(
          reportResult: AsyncValue.error(Exception('Please select both start and end dates.'), StackTrace.current),
        );
        return;
      }
      if (start.isAfter(end)) {
        state = state.copyWith(
          reportResult: AsyncValue.error(Exception('Start date cannot be after end date.'), StackTrace.current),
        );
        return;
      }
      if (start.isAfter(DateTime.now()) || end.isAfter(DateTime.now())) {
        state = state.copyWith(
          reportResult: AsyncValue.error(Exception('Future dates are not permitted.'), StackTrace.current),
        );
        return;
      }
    } else {
      if (state.selectedId == null) {
        state = state.copyWith(
          reportResult: AsyncValue.error(Exception('Please select a target option.'), StackTrace.current),
        );
        return;
      }
    }

    state = state.copyWith(reportResult: const AsyncValue.loading());

    try {
      dynamic result;
      final formatter = DateFormat('yyyy-MM-dd');

      switch (type) {
        case AdminReportType.student:
          result = await repository.getStudentReport(state.selectedId!);
          break;
        case AdminReportType.faculty:
          result = await repository.getFacultyReport(state.selectedId!);
          break;
        case AdminReportType.subject:
          result = await repository.getSubjectReport(state.selectedId!);
          break;
        case AdminReportType.course:
          result = await repository.getCourseReport(state.selectedId!);
          break;
        case AdminReportType.department:
          result = await repository.getDepartmentReport(state.selectedId!);
          break;
        case AdminReportType.academicYear:
          result = await repository.getAcademicYearReport(state.selectedId!);
          break;
        case AdminReportType.sessionSummary:
          result = await repository.getSessionSummary(state.selectedId!);
          break;
        case AdminReportType.dateRange:
          final startStr = formatter.format(state.startDate!);
          final endStr = formatter.format(state.endDate!);
          result = await repository.getDateRangeReport(startStr, endStr);
          break;
      }


      state = state.copyWith(reportResult: AsyncValue.data(result));
    } catch (e, stack) {
      state = state.copyWith(reportResult: AsyncValue.error(e, stack));
    }
  }
}
