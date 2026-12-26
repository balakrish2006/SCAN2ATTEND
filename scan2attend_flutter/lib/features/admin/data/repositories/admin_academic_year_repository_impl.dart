import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/repositories/admin_academic_year_repository.dart';
import '../models/admin_academic_year_model.dart';
import '../sources/admin_academic_year_remote_data_source.dart';

part 'admin_academic_year_repository_impl.g.dart';

class AdminAcademicYearRepositoryImpl implements AdminAcademicYearRepository {
  final AdminAcademicYearRemoteDataSource _remoteDataSource;

  AdminAcademicYearRepositoryImpl(this._remoteDataSource);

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
  Future<List<AdminAcademicYearModel>> getAllAcademicYears() async {
    try {
      return await _remoteDataSource.getAllAcademicYears();
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AdminAcademicYearModel> getAcademicYearById(int academicYearId) async {
    try {
      return await _remoteDataSource.getAcademicYearById(academicYearId);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AdminAcademicYearModel> createAcademicYear(Map<String, dynamic> data) async {
    try {
      return await _remoteDataSource.createAcademicYear(data);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AdminAcademicYearModel> updateAcademicYear(int academicYearId, Map<String, dynamic> data) async {
    try {
      return await _remoteDataSource.updateAcademicYear(academicYearId, data);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<void> deleteAcademicYear(int academicYearId) async {
    try {
      await _remoteDataSource.deleteAcademicYear(academicYearId);
    } catch (e) {
      throw _handleException(e);
    }
  }
}

@riverpod
AdminAcademicYearRepository adminAcademicYearRepository(AdminAcademicYearRepositoryRef ref) {
  final remoteDataSource = ref.watch(adminAcademicYearRemoteDataSourceProvider);
  return AdminAcademicYearRepositoryImpl(remoteDataSource);
}
