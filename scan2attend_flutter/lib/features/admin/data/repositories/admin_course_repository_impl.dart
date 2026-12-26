import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/repositories/admin_course_repository.dart';
import '../models/admin_course_model.dart';
import '../sources/admin_course_remote_data_source.dart';

part 'admin_course_repository_impl.g.dart';

class AdminCourseRepositoryImpl implements AdminCourseRepository {
  final AdminCourseRemoteDataSource _remoteDataSource;

  AdminCourseRepositoryImpl(this._remoteDataSource);

  Exception _handleException(dynamic e) {
    if (e is DioException) {
      if (e.response != null && e.response!.data is Map) {
        final data = e.response!.data as Map;
        final message = data['message'] as String?;
        return ServerException(message: message ?? 'An unexpected error occurred.');
      }
      return ServerException(message: e.message ?? 'An unexpected error occurred.');
    }
    return UnexpectedException(message: e.toString());
  }

  @override
  Future<List<AdminCourseModel>> getAllCourses() async {
    try {
      return await _remoteDataSource.getAllCourses();
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AdminCourseModel> getCourseById(int courseId) async {
    try {
      return await _remoteDataSource.getCourseById(courseId);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AdminCourseModel> createCourse(Map<String, dynamic> data) async {
    try {
      return await _remoteDataSource.createCourse(data);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AdminCourseModel> updateCourse(int courseId, Map<String, dynamic> data) async {
    try {
      return await _remoteDataSource.updateCourse(courseId, data);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<void> deleteCourse(int courseId) async {
    try {
      await _remoteDataSource.deleteCourse(courseId);
    } catch (e) {
      throw _handleException(e);
    }
  }
}

@riverpod
AdminCourseRepository adminCourseRepository(AdminCourseRepositoryRef ref) {
  final remoteDataSource = ref.watch(adminCourseRemoteDataSourceProvider);
  return AdminCourseRepositoryImpl(remoteDataSource);
}
