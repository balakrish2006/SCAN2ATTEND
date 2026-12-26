import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../app/providers/global_providers.dart';
import '../models/admin_semester_model.dart';

part 'admin_semester_remote_data_source.g.dart';

class AdminSemesterRemoteDataSource {
  final Dio _dio;

  AdminSemesterRemoteDataSource(this._dio);

  Future<List<AdminSemesterModel>> getAllSemesters() async {
    final response = await _dio.get('/api/semesters');
    final responseData = response.data as Map<String, dynamic>;
    final list = responseData['data'] as List<dynamic>;
    return list.map((e) => AdminSemesterModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<AdminSemesterModel> getSemesterById(int semesterId) async {
    final response = await _dio.get('/api/semesters/$semesterId');
    final responseData = response.data as Map<String, dynamic>;
    return AdminSemesterModel.fromJson(responseData['data'] as Map<String, dynamic>);
  }

  Future<AdminSemesterModel> createSemester(Map<String, dynamic> data) async {
    final response = await _dio.post('/api/semesters', data: data);
    final responseData = response.data as Map<String, dynamic>;
    return AdminSemesterModel.fromJson(responseData['data'] as Map<String, dynamic>);
  }

  Future<AdminSemesterModel> updateSemester(int semesterId, Map<String, dynamic> data) async {
    final response = await _dio.put('/api/semesters/$semesterId', data: data);
    final responseData = response.data as Map<String, dynamic>;
    return AdminSemesterModel.fromJson(responseData['data'] as Map<String, dynamic>);
  }

  Future<void> deleteSemester(int semesterId) async {
    await _dio.delete('/api/semesters/$semesterId');
  }
}

@riverpod
AdminSemesterRemoteDataSource adminSemesterRemoteDataSource(AdminSemesterRemoteDataSourceRef ref) {
  return AdminSemesterRemoteDataSource(ref.watch(dioProvider));
}
