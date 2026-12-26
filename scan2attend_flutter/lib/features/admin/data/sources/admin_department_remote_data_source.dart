import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../app/providers/global_providers.dart';
import '../models/admin_department_model.dart';

part 'admin_department_remote_data_source.g.dart';

class AdminDepartmentRemoteDataSource {
  final Dio _dio;

  AdminDepartmentRemoteDataSource(this._dio);

  Future<List<AdminDepartmentModel>> getAllDepartments() async {
    final response = await _dio.get('/api/departments');
    final responseData = response.data as Map<String, dynamic>;
    final list = responseData['data'] as List<dynamic>;
    return list.map((e) => AdminDepartmentModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<AdminDepartmentModel> getDepartmentById(int departmentId) async {
    final response = await _dio.get('/api/departments/$departmentId');
    final responseData = response.data as Map<String, dynamic>;
    return AdminDepartmentModel.fromJson(responseData['data'] as Map<String, dynamic>);
  }

  Future<AdminDepartmentModel> createDepartment(Map<String, dynamic> data) async {
    final response = await _dio.post('/api/departments', data: data);
    final responseData = response.data as Map<String, dynamic>;
    return AdminDepartmentModel.fromJson(responseData['data'] as Map<String, dynamic>);
  }

  Future<AdminDepartmentModel> updateDepartment(int departmentId, Map<String, dynamic> data) async {
    final response = await _dio.put('/api/departments/$departmentId', data: data);
    final responseData = response.data as Map<String, dynamic>;
    return AdminDepartmentModel.fromJson(responseData['data'] as Map<String, dynamic>);
  }

  Future<void> deleteDepartment(int departmentId) async {
    await _dio.delete('/api/departments/$departmentId');
  }
}

@riverpod
AdminDepartmentRemoteDataSource adminDepartmentRemoteDataSource(AdminDepartmentRemoteDataSourceRef ref) {
  return AdminDepartmentRemoteDataSource(ref.watch(dioProvider));
}
