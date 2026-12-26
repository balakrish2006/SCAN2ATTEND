import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../app/providers/global_providers.dart';
import '../models/admin_student_model.dart';
import '../models/admin_course_model.dart';

part 'admin_student_remote_data_source.g.dart';

class AdminStudentRemoteDataSource {
  final Dio _dio;

  AdminStudentRemoteDataSource(this._dio);

  Future<List<AdminStudentModel>> getAllStudents() async {
    final response = await _dio.get('/api/students');
    final responseData = response.data as Map<String, dynamic>;
    final list = responseData['data'] as List<dynamic>;
    return list.map((e) => AdminStudentModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<AdminStudentModel> getStudentById(int studentId) async {
    final response = await _dio.get('/api/students/$studentId');
    final responseData = response.data as Map<String, dynamic>;
    return AdminStudentModel.fromJson(responseData['data'] as Map<String, dynamic>);
  }

  Future<AdminStudentModel> getStudentByRegisterNumber(String registerNumber) async {
    final response = await _dio.get('/api/students/register-number/$registerNumber');
    final responseData = response.data as Map<String, dynamic>;
    return AdminStudentModel.fromJson(responseData['data'] as Map<String, dynamic>);
  }

  Future<void> registerStudent(Map<String, dynamic> registerData) async {
    await _dio.post('/api/auth/register/student', data: registerData);
  }

  Future<AdminStudentModel> updateStudent(int studentId, Map<String, dynamic> updateData) async {
    final response = await _dio.put('/api/students/$studentId', data: updateData);
    final responseData = response.data as Map<String, dynamic>;
    return AdminStudentModel.fromJson(responseData['data'] as Map<String, dynamic>);
  }

  Future<void> deleteStudent(int studentId) async {
    await _dio.delete('/api/students/$studentId');
  }

  Future<List<AdminCourseModel>> getAllCourses() async {
    final response = await _dio.get('/api/courses');
    final responseData = response.data as Map<String, dynamic>;
    final list = responseData['data'] as List<dynamic>;
    return list.map((e) => AdminCourseModel.fromJson(e as Map<String, dynamic>)).toList();
  }
}

@riverpod
AdminStudentRemoteDataSource adminStudentRemoteDataSource(AdminStudentRemoteDataSourceRef ref) {
  final dioClient = ref.watch(dioProvider);
  return AdminStudentRemoteDataSource(dioClient);
}
