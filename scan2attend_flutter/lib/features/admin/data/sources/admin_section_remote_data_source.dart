import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../app/providers/global_providers.dart';
import '../models/admin_section_model.dart';

part 'admin_section_remote_data_source.g.dart';

class AdminSectionRemoteDataSource {
  final Dio _dio;

  AdminSectionRemoteDataSource(this._dio);

  Future<List<AdminSectionModel>> getAllSections() async {
    final response = await _dio.get('/api/sections');
    final responseData = response.data as Map<String, dynamic>;
    final list = responseData['data'] as List<dynamic>;
    return list.map((e) => AdminSectionModel.fromJson(e as Map<String, dynamic>)).toList();
  }
}

@riverpod
AdminSectionRemoteDataSource adminSectionRemoteDataSource(AdminSectionRemoteDataSourceRef ref) {
  return AdminSectionRemoteDataSource(ref.watch(dioProvider));
}
