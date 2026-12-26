import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/repositories/admin_semester_repository.dart';
import '../models/admin_semester_model.dart';
import '../sources/admin_semester_remote_data_source.dart';

part 'admin_semester_repository_impl.g.dart';

class AdminSemesterRepositoryImpl implements AdminSemesterRepository {
  final AdminSemesterRemoteDataSource _remoteDataSource;

  AdminSemesterRepositoryImpl(this._remoteDataSource);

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
  Future<List<AdminSemesterModel>> getAllSemesters() async {
    try {
      return await _remoteDataSource.getAllSemesters();
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AdminSemesterModel> getSemesterById(int semesterId) async {
    try {
      return await _remoteDataSource.getSemesterById(semesterId);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AdminSemesterModel> createSemester(Map<String, dynamic> data) async {
    try {
      return await _remoteDataSource.createSemester(data);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AdminSemesterModel> updateSemester(int semesterId, Map<String, dynamic> data) async {
    try {
      return await _remoteDataSource.updateSemester(semesterId, data);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<void> deleteSemester(int semesterId) async {
    try {
      await _remoteDataSource.deleteSemester(semesterId);
    } catch (e) {
      throw _handleException(e);
    }
  }
}

@riverpod
AdminSemesterRepository adminSemesterRepository(AdminSemesterRepositoryRef ref) {
  final remoteDataSource = ref.watch(adminSemesterRemoteDataSourceProvider);
  return AdminSemesterRepositoryImpl(remoteDataSource);
}
