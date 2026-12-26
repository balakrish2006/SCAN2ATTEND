import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/repositories/admin_reports_repository.dart';
import '../models/admin_reports_model.dart';
import '../sources/admin_reports_remote_data_source.dart';

part 'admin_reports_repository_impl.g.dart';

class AdminReportsRepositoryImpl implements AdminReportsRepository {
  final AdminReportsRemoteDataSource _remoteDataSource;

  AdminReportsRepositoryImpl(this._remoteDataSource);

  Exception _handleException(dynamic e) {
    if (e is DioException) {
      if (e.response != null && e.response!.data is Map) {
        final data = e.response!.data as Map;
        final message = data['message'] as String?;
        return ServerException(
          message: message ?? 'An unexpected error occurred.',
          statusCode: e.response!.statusCode ?? 500,
        );
      }
      return ServerException(
        message: e.message ?? 'An unexpected error occurred.',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
    return UnexpectedException(message: e.toString());
  }

  @override
  Future<StudentAttendanceReportModel> getStudentReport(int studentId) async {
    try {
      return await _remoteDataSource.getStudentReport(studentId);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<FacultyAttendanceReportModel> getFacultyReport(int facultyId) async {
    try {
      return await _remoteDataSource.getFacultyReport(facultyId);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<SubjectAttendanceReportModel> getSubjectReport(int subjectId) async {
    try {
      return await _remoteDataSource.getSubjectReport(subjectId);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<CourseAttendanceReportModel> getCourseReport(int courseId) async {
    try {
      return await _remoteDataSource.getCourseReport(courseId);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<DepartmentAttendanceReportModel> getDepartmentReport(int departmentId) async {
    try {
      return await _remoteDataSource.getDepartmentReport(departmentId);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AcademicYearAttendanceReportModel> getAcademicYearReport(int academicYearId) async {
    try {
      return await _remoteDataSource.getAcademicYearReport(academicYearId);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<DateRangeAttendanceReportModel> getDateRangeReport(String startDate, String endDate) async {
    try {
      return await _remoteDataSource.getDateRangeReport(startDate, endDate);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AttendanceSummaryModel> getSessionSummary(int sessionId) async {
    try {
      return await _remoteDataSource.getSessionSummary(sessionId);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<List<AttendanceSessionResponseModel>> getSessionsByAcademicYear(int academicYearId) async {
    try {
      return await _remoteDataSource.getSessionsByAcademicYear(academicYearId);
    } catch (e) {
      throw _handleException(e);
    }
  }
}

@riverpod
AdminReportsRepository adminReportsRepository(AdminReportsRepositoryRef ref) {
  final remoteDataSource = ref.watch(adminReportsRemoteDataSourceProvider);
  return AdminReportsRepositoryImpl(remoteDataSource);
}
