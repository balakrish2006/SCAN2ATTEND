import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/repositories/admin_repository.dart';
import '../models/admin_dashboard_model.dart';
import '../sources/admin_remote_data_source.dart';

part 'admin_repository_impl.g.dart';

class AdminRepositoryImpl implements AdminRepository {
  final AdminRemoteDataSource _remoteDataSource;

  AdminRepositoryImpl(this._remoteDataSource);

  Exception _handleException(dynamic e) {
    if (e is DioException) {
      if (e.error is Exception) {
        final innerException = e.error as Exception;
        return innerException;
      }
      return ServerException(message: e.message ?? 'An unexpected error occurred.');
    }
    return UnexpectedException(message: e.toString());
  }

  @override
  Future<AdminDashboardModel> getDashboard() async {
    try {
      return await _remoteDataSource.getDashboard();
    } catch (e) {
      throw _handleException(e);
    }
  }
}

@riverpod
AdminRepository adminRepository(AdminRepositoryRef ref) {
  final remoteDataSource = ref.watch(adminRemoteDataSourceProvider);
  return AdminRepositoryImpl(remoteDataSource);
}
