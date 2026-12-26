import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../app/providers/global_providers.dart';
import '../models/admin_subject_model.dart';
import '../models/admin_semester_model.dart';

part 'admin_subject_remote_data_source.g.dart';

class AdminSubjectRemoteDataSource {
  final Dio _dio;

  AdminSubjectRemoteDataSource(this._dio);

  Future<List<AdminSubjectModel>> getAllSubjects() async {
    final response = await _dio.get('/api/subjects');
    final responseData = response.data as Map<String, dynamic>;
    final list = responseData['data'] as List<dynamic>;
    return list.map((e) => AdminSubjectModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<AdminSubjectModel> getSubjectById(int subjectId) async {
    final response = await _dio.get('/api/subjects/$subjectId');
    final responseData = response.data as Map<String, dynamic>;
    return AdminSubjectModel.fromJson(responseData['data'] as Map<String, dynamic>);
  }

  Future<AdminSubjectModel> createSubject(Map<String, dynamic> data) async {
    final response = await _dio.post('/api/subjects', data: data);
    final responseData = response.data as Map<String, dynamic>;
    return AdminSubjectModel.fromJson(responseData['data'] as Map<String, dynamic>);
  }

  Future<AdminSubjectModel> updateSubject(int subjectId, Map<String, dynamic> data) async {
    final response = await _dio.put('/api/subjects/$subjectId', data: data);
    final responseData = response.data as Map<String, dynamic>;
    return AdminSubjectModel.fromJson(responseData['data'] as Map<String, dynamic>);
  }

  Future<void> deleteSubject(int subjectId) async {
    await _dio.delete('/api/subjects/$subjectId');
  }

  Future<List<AdminSemesterModel>> getAllSemesters() async {
    final response = await _dio.get('/api/semesters');
    final responseData = response.data as Map<String, dynamic>;
    final list = responseData['data'] as List<dynamic>;
    return list.map((e) => AdminSemesterModel.fromJson(e as Map<String, dynamic>)).toList();
  }
}

@riverpod
AdminSubjectRemoteDataSource adminSubjectRemoteDataSource(AdminSubjectRemoteDataSourceRef ref) {
  return AdminSubjectRemoteDataSource(ref.watch(dioProvider));
}
