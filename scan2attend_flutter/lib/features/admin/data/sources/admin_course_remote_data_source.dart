import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../app/providers/global_providers.dart';
import '../models/admin_course_model.dart';

part 'admin_course_remote_data_source.g.dart';

class AdminCourseRemoteDataSource {
  final Dio _dio;

  AdminCourseRemoteDataSource(this._dio);

  Future<List<AdminCourseModel>> getAllCourses() async {
    final response = await _dio.get('/api/courses');
    final responseData = response.data as Map<String, dynamic>;
    final list = responseData['data'] as List<dynamic>;
    return list.map((e) => AdminCourseModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<AdminCourseModel> getCourseById(int courseId) async {
    final response = await _dio.get('/api/courses/$courseId');
    final responseData = response.data as Map<String, dynamic>;
    return AdminCourseModel.fromJson(responseData['data'] as Map<String, dynamic>);
  }

  Future<AdminCourseModel> createCourse(Map<String, dynamic> data) async {
    final response = await _dio.post('/api/courses', data: data);
    final responseData = response.data as Map<String, dynamic>;
    return AdminCourseModel.fromJson(responseData['data'] as Map<String, dynamic>);
  }

  Future<AdminCourseModel> updateCourse(int courseId, Map<String, dynamic> data) async {
    final response = await _dio.put('/api/courses/$courseId', data: data);
    final responseData = response.data as Map<String, dynamic>;
    return AdminCourseModel.fromJson(responseData['data'] as Map<String, dynamic>);
  }

  Future<void> deleteCourse(int courseId) async {
    await _dio.delete('/api/courses/$courseId');
  }
}

@riverpod
AdminCourseRemoteDataSource adminCourseRemoteDataSource(AdminCourseRemoteDataSourceRef ref) {
  return AdminCourseRemoteDataSource(ref.watch(dioProvider));
}
