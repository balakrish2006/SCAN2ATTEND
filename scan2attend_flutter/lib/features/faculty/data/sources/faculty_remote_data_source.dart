import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../app/providers/global_providers.dart';
import '../models/faculty_dashboard_model.dart';
import '../models/attendance_session_model.dart';
import '../models/subject_allocation_model.dart';
import '../models/create_session_request.dart';

part 'faculty_remote_data_source.g.dart';

class FacultyRemoteDataSource {
  final Dio _dio;

  FacultyRemoteDataSource(this._dio);

  Future<FacultyDashboardModel> getDashboard() async {
    final response = await _dio.get('/api/faculty/dashboard');
    final responseData = response.data as Map<String, dynamic>;
    final dataMap = responseData['data'] as Map<String, dynamic>;
    return FacultyDashboardModel.fromJson(dataMap);
  }

  Future<List<SubjectAllocationModel>> getActiveAllocations() async {
    final response = await _dio.get('/api/subject-allocations/my/active');
    final responseData = response.data as Map<String, dynamic>;
    final dataList = responseData['data'] as List<dynamic>;
    return dataList.map((item) => SubjectAllocationModel.fromJson(item as Map<String, dynamic>)).toList();
  }

  Future<AttendanceSessionModel> createSession(CreateSessionRequestModel request) async {
    final response = await _dio.post(
      '/api/attendance-sessions',
      data: request.toJson(),
    );
    final responseData = response.data as Map<String, dynamic>;
    final dataMap = responseData['data'] as Map<String, dynamic>;
    return AttendanceSessionModel.fromJson(dataMap);
  }

  Future<AttendanceSessionModel> getActiveSession() async {
    final response = await _dio.get('/api/attendance-sessions/active');
    final responseData = response.data as Map<String, dynamic>;
    final dataMap = responseData['data'] as Map<String, dynamic>;
    return AttendanceSessionModel.fromJson(dataMap);
  }

  Future<AttendanceSessionModel> closeSession(int sessionId) async {
    final response = await _dio.put('/api/attendance-sessions/$sessionId/close');
    final responseData = response.data as Map<String, dynamic>;
    final dataMap = responseData['data'] as Map<String, dynamic>;
    return AttendanceSessionModel.fromJson(dataMap);
  }

  Future<Map<String, dynamic>> getAttendanceCount(int sessionId) async {
    final response = await _dio.get('/api/attendance-sessions/$sessionId/attendance-count');
    final responseData = response.data as Map<String, dynamic>;
    return responseData['data'] as Map<String, dynamic>;
  }
}

@riverpod
FacultyRemoteDataSource facultyRemoteDataSource(FacultyRemoteDataSourceRef ref) {
  final dioClient = ref.watch(dioProvider);
  return FacultyRemoteDataSource(dioClient);
}
