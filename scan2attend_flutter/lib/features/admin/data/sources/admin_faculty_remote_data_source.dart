import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../app/providers/global_providers.dart';
import '../models/admin_faculty_model.dart';
import '../models/admin_department_model.dart';

part 'admin_faculty_remote_data_source.g.dart';

class AdminFacultyRemoteDataSource {
  final Dio _dio;

  AdminFacultyRemoteDataSource(this._dio);

  Future<List<AdminFacultyModel>> getAllFaculty() async {
    final response = await _dio.get('/api/faculty');
    final responseData = response.data as Map<String, dynamic>;
    final list = responseData['data'] as List<dynamic>;
    return list.map((e) => AdminFacultyModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<AdminFacultyModel> getFacultyById(int facultyId) async {
    final response = await _dio.get('/api/faculty/$facultyId');
    final responseData = response.data as Map<String, dynamic>;
    return AdminFacultyModel.fromJson(responseData['data'] as Map<String, dynamic>);
  }

  Future<void> registerFaculty(Map<String, dynamic> registerData) async {
    await _dio.post('/api/auth/register/faculty', data: registerData);
  }

  Future<AdminFacultyModel> updateFaculty(int facultyId, Map<String, dynamic> updateData) async {
    final response = await _dio.put('/api/faculty/$facultyId', data: updateData);
    final responseData = response.data as Map<String, dynamic>;
    return AdminFacultyModel.fromJson(responseData['data'] as Map<String, dynamic>);
  }

  Future<void> deleteFaculty(int facultyId) async {
    await _dio.delete('/api/faculty/$facultyId');
  }

  Future<List<AdminDepartmentModel>> getAllDepartments() async {
    final response = await _dio.get('/api/departments');
    final responseData = response.data as Map<String, dynamic>;
    final list = responseData['data'] as List<dynamic>;
    return list.map((e) => AdminDepartmentModel.fromJson(e as Map<String, dynamic>)).toList();
  }
}

@riverpod
AdminFacultyRemoteDataSource adminFacultyRemoteDataSource(AdminFacultyRemoteDataSourceRef ref) {
  return AdminFacultyRemoteDataSource(ref.watch(dioProvider));
}
