import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../app/providers/global_providers.dart';
import '../models/student_dashboard_model.dart';
import '../models/student_response.dart';
import '../models/attendance_history_page_model.dart';
import '../models/mark_attendance_request.dart';
import '../models/attendance_response.dart';

part 'student_remote_data_source.g.dart';

class StudentRemoteDataSource {
  final Dio _dio;

  StudentRemoteDataSource(this._dio);

  Future<StudentDashboardModel> getDashboard() async {
    final response = await _dio.get('/api/student/dashboard');
    final responseData = response.data as Map<String, dynamic>;
    final dataMap = responseData['data'] as Map<String, dynamic>;
    return StudentDashboardModel.fromJson(dataMap);
  }

  Future<StudentResponseModel> getStudentProfile() async {
    final response = await _dio.get('/api/students/me');
    final responseData = response.data as Map<String, dynamic>;
    final dataMap = responseData['data'] as Map<String, dynamic>;
    return StudentResponseModel.fromJson(dataMap);
  }

  Future<AttendanceHistoryPageModel> getAttendanceHistory({
    required int page,
    required int size,
  }) async {
    final response = await _dio.get(
      '/api/attendance/my/history',
      queryParameters: {
        'page': page,
        'size': size,
        'sort': 'attendanceTime,desc',
      },
    );
    final responseData = response.data as Map<String, dynamic>;
    final dataMap = responseData['data'] as Map<String, dynamic>;
    return AttendanceHistoryPageModel.fromJson(dataMap);
  }

  Future<AttendanceResponseModel> markAttendance(MarkAttendanceRequestModel request) async {
    final response = await _dio.post(
      '/api/attendance/mark',
      data: request.toJson(),
    );
    final responseData = response.data as Map<String, dynamic>;
    final dataMap = responseData['data'] as Map<String, dynamic>;
    return AttendanceResponseModel.fromJson(dataMap);
  }
}

@riverpod
StudentRemoteDataSource studentRemoteDataSource(StudentRemoteDataSourceRef ref) {
  final dioClient = ref.watch(dioProvider);
  return StudentRemoteDataSource(dioClient);
}
