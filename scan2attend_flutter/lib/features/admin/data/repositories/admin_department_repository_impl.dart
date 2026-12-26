import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/repositories/admin_department_repository.dart';
import '../models/admin_department_model.dart';
import '../sources/admin_department_remote_data_source.dart';

part 'admin_department_repository_impl.g.dart';

class AdminDepartmentRepositoryImpl implements AdminDepartmentRepository {
  final AdminDepartmentRemoteDataSource _remoteDataSource;

  AdminDepartmentRepositoryImpl(this._remoteDataSource);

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
  Future<List<AdminDepartmentModel>> getAllDepartments() async {
    try {
      return await _remoteDataSource.getAllDepartments();
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AdminDepartmentModel> getDepartmentById(int departmentId) async {
    try {
      return await _remoteDataSource.getDepartmentById(departmentId);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AdminDepartmentModel> createDepartment(Map<String, dynamic> data) async {
    try {
      return await _remoteDataSource.createDepartment(data);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AdminDepartmentModel> updateDepartment(int departmentId, Map<String, dynamic> data) async {
    try {
      return await _remoteDataSource.updateDepartment(departmentId, data);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<void> deleteDepartment(int departmentId) async {
    try {
      await _remoteDataSource.deleteDepartment(departmentId);
    } catch (e) {
      throw _handleException(e);
    }
  }
}

@riverpod
AdminDepartmentRepository adminDepartmentRepository(AdminDepartmentRepositoryRef ref) {
  final remoteDataSource = ref.watch(adminDepartmentRemoteDataSourceProvider);
  return AdminDepartmentRepositoryImpl(remoteDataSource);
}
