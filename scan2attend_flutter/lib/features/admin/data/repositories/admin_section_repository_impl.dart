import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/repositories/admin_section_repository.dart';
import '../models/admin_section_model.dart';
import '../sources/admin_section_remote_data_source.dart';

part 'admin_section_repository_impl.g.dart';

class AdminSectionRepositoryImpl implements AdminSectionRepository {
  final AdminSectionRemoteDataSource _remoteDataSource;

  AdminSectionRepositoryImpl(this._remoteDataSource);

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
  Future<List<AdminSectionModel>> getAllSections() async {
    try {
      return await _remoteDataSource.getAllSections();
    } catch (e) {
      throw _handleException(e);
    }
  }
}

@riverpod
AdminSectionRepository adminSectionRepository(AdminSectionRepositoryRef ref) {
  final remoteDataSource = ref.watch(adminSectionRemoteDataSourceProvider);
  return AdminSectionRepositoryImpl(remoteDataSource);
}
