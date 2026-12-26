import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/repositories/admin_faculty_repository.dart';
import '../models/admin_faculty_model.dart';
import '../models/admin_department_model.dart';
import '../sources/admin_faculty_remote_data_source.dart';

part 'admin_faculty_repository_impl.g.dart';

class AdminFacultyRepositoryImpl implements AdminFacultyRepository {
  final AdminFacultyRemoteDataSource _remoteDataSource;

  AdminFacultyRepositoryImpl(this._remoteDataSource);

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
  Future<List<AdminFacultyModel>> getAllFaculty() async {
    try {
      return await _remoteDataSource.getAllFaculty();
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AdminFacultyModel> getFacultyById(int facultyId) async {
    try {
      return await _remoteDataSource.getFacultyById(facultyId);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<void> registerFaculty(Map<String, dynamic> registerData) async {
    try {
      await _remoteDataSource.registerFaculty(registerData);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AdminFacultyModel> updateFaculty(int facultyId, Map<String, dynamic> updateData) async {
    try {
      return await _remoteDataSource.updateFaculty(facultyId, updateData);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<void> deleteFaculty(int facultyId) async {
    try {
      await _remoteDataSource.deleteFaculty(facultyId);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<List<AdminDepartmentModel>> getAllDepartments() async {
    try {
      return await _remoteDataSource.getAllDepartments();
    } catch (e) {
      throw _handleException(e);
    }
  }
}

@riverpod
AdminFacultyRepository adminFacultyRepository(AdminFacultyRepositoryRef ref) {
  final remoteDataSource = ref.watch(adminFacultyRemoteDataSourceProvider);
  return AdminFacultyRepositoryImpl(remoteDataSource);
}
