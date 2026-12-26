import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/repositories/admin_student_repository.dart';
import '../models/admin_student_model.dart';
import '../models/admin_course_model.dart';
import '../sources/admin_student_remote_data_source.dart';

part 'admin_student_repository_impl.g.dart';

class AdminStudentRepositoryImpl implements AdminStudentRepository {
  final AdminStudentRemoteDataSource _remoteDataSource;

  AdminStudentRepositoryImpl(this._remoteDataSource);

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
  Future<List<AdminStudentModel>> getAllStudents() async {
    try {
      return await _remoteDataSource.getAllStudents();
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AdminStudentModel> getStudentById(int studentId) async {
    try {
      return await _remoteDataSource.getStudentById(studentId);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AdminStudentModel> getStudentByRegisterNumber(String registerNumber) async {
    try {
      return await _remoteDataSource.getStudentByRegisterNumber(registerNumber);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<void> registerStudent(Map<String, dynamic> registerData) async {
    try {
      await _remoteDataSource.registerStudent(registerData);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AdminStudentModel> updateStudent(int studentId, Map<String, dynamic> updateData) async {
    try {
      return await _remoteDataSource.updateStudent(studentId, updateData);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<void> deleteStudent(int studentId) async {
    try {
      await _remoteDataSource.deleteStudent(studentId);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<List<AdminCourseModel>> getAllCourses() async {
    try {
      return await _remoteDataSource.getAllCourses();
    } catch (e) {
      throw _handleException(e);
    }
  }
}

@riverpod
AdminStudentRepository adminStudentRepository(AdminStudentRepositoryRef ref) {
  final remoteDataSource = ref.watch(adminStudentRemoteDataSourceProvider);
  return AdminStudentRepositoryImpl(remoteDataSource);
}
