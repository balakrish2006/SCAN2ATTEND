import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../app/providers/global_providers.dart';
import '../models/admin_reports_model.dart';

part 'admin_reports_remote_data_source.g.dart';

class AdminReportsRemoteDataSource {
  final Dio _dio;

  AdminReportsRemoteDataSource(this._dio);

  Future<StudentAttendanceReportModel> getStudentReport(int studentId) async {
    final response = await _dio.get('/api/reports/student/$studentId');
    final responseData = response.data as Map<String, dynamic>;
    final dataMap = responseData['data'] as Map<String, dynamic>;
    return StudentAttendanceReportModel.fromJson(dataMap);
  }

  Future<FacultyAttendanceReportModel> getFacultyReport(int facultyId) async {
    final response = await _dio.get('/api/reports/faculty/$facultyId');
    final responseData = response.data as Map<String, dynamic>;
    final dataMap = responseData['data'] as Map<String, dynamic>;
    return FacultyAttendanceReportModel.fromJson(dataMap);
  }

  Future<SubjectAttendanceReportModel> getSubjectReport(int subjectId) async {
    final response = await _dio.get('/api/reports/subject/$subjectId');
    final responseData = response.data as Map<String, dynamic>;
    final dataMap = responseData['data'] as Map<String, dynamic>;
    return SubjectAttendanceReportModel.fromJson(dataMap);
  }

  Future<CourseAttendanceReportModel> getCourseReport(int courseId) async {
    final response = await _dio.get('/api/reports/course/$courseId');
    final responseData = response.data as Map<String, dynamic>;
    final dataMap = responseData['data'] as Map<String, dynamic>;
    return CourseAttendanceReportModel.fromJson(dataMap);
  }

  Future<DepartmentAttendanceReportModel> getDepartmentReport(int departmentId) async {
    final response = await _dio.get('/api/reports/department/$departmentId');
    final responseData = response.data as Map<String, dynamic>;
    final dataMap = responseData['data'] as Map<String, dynamic>;
    return DepartmentAttendanceReportModel.fromJson(dataMap);
  }

  Future<AcademicYearAttendanceReportModel> getAcademicYearReport(int academicYearId) async {
    final response = await _dio.get('/api/reports/academic-year/$academicYearId');
    final responseData = response.data as Map<String, dynamic>;
    final dataMap = responseData['data'] as Map<String, dynamic>;
    return AcademicYearAttendanceReportModel.fromJson(dataMap);
  }

  Future<DateRangeAttendanceReportModel> getDateRangeReport(String startDate, String endDate) async {
    final response = await _dio.get(
      '/api/reports/date-range',
      queryParameters: {
        'startDate': startDate,
        'endDate': endDate,
      },
    );
    final responseData = response.data as Map<String, dynamic>;
    final dataMap = responseData['data'] as Map<String, dynamic>;
    return DateRangeAttendanceReportModel.fromJson(dataMap);
  }

  Future<AttendanceSummaryModel> getSessionSummary(int sessionId) async {
    final response = await _dio.get('/api/attendance/session/$sessionId/summary');
    final responseData = response.data as Map<String, dynamic>;
    final dataMap = responseData['data'] as Map<String, dynamic>;
    return AttendanceSummaryModel.fromJson(dataMap);
  }

  Future<List<AttendanceSessionResponseModel>> getSessionsByAcademicYear(int academicYearId) async {
    final response = await _dio.get('/api/attendance-sessions/academic-year/$academicYearId');
    final responseData = response.data as Map<String, dynamic>;
    final list = responseData['data'] as List;
    return list.map((item) => AttendanceSessionResponseModel.fromJson(item as Map<String, dynamic>)).toList();
  }
}

@riverpod
AdminReportsRemoteDataSource adminReportsRemoteDataSource(AdminReportsRemoteDataSourceRef ref) {
  final dioClient = ref.watch(dioProvider);
  return AdminReportsRemoteDataSource(dioClient);
}
