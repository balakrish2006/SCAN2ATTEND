import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../app/providers/global_providers.dart';
import '../models/admin_dashboard_model.dart';

part 'admin_remote_data_source.g.dart';

class AdminRemoteDataSource {
  final Dio _dio;

  AdminRemoteDataSource(this._dio);

  Future<AdminDashboardModel> getDashboard() async {
    final response = await _dio.get('/api/admin/dashboard');
    final responseData = response.data as Map<String, dynamic>;
    final dataMap = responseData['data'] as Map<String, dynamic>;
    return AdminDashboardModel.fromJson(dataMap);
  }
}

@riverpod
AdminRemoteDataSource adminRemoteDataSource(AdminRemoteDataSourceRef ref) {
  final dioClient = ref.watch(dioProvider);
  return AdminRemoteDataSource(dioClient);
}
