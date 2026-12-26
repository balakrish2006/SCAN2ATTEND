import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../app/providers/global_providers.dart';
import '../models/admin_academic_year_model.dart';

part 'admin_academic_year_remote_data_source.g.dart';

class AdminAcademicYearRemoteDataSource {
  final Dio _dio;

  AdminAcademicYearRemoteDataSource(this._dio);

  Future<List<AdminAcademicYearModel>> getAllAcademicYears() async {
    final response = await _dio.get('/api/academic-years');
    final responseData = response.data as Map<String, dynamic>;
    final list = responseData['data'] as List<dynamic>;
    return list.map((e) => AdminAcademicYearModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<AdminAcademicYearModel> getAcademicYearById(int academicYearId) async {
    final response = await _dio.get('/api/academic-years/$academicYearId');
    final responseData = response.data as Map<String, dynamic>;
    return AdminAcademicYearModel.fromJson(responseData['data'] as Map<String, dynamic>);
  }

  Future<AdminAcademicYearModel> createAcademicYear(Map<String, dynamic> data) async {
    final response = await _dio.post('/api/academic-years', data: data);
    final responseData = response.data as Map<String, dynamic>;
    return AdminAcademicYearModel.fromJson(responseData['data'] as Map<String, dynamic>);
  }

  Future<AdminAcademicYearModel> updateAcademicYear(int academicYearId, Map<String, dynamic> data) async {
    final response = await _dio.put('/api/academic-years/$academicYearId', data: data);
    final responseData = response.data as Map<String, dynamic>;
    return AdminAcademicYearModel.fromJson(responseData['data'] as Map<String, dynamic>);
  }

  Future<void> deleteAcademicYear(int academicYearId) async {
    await _dio.delete('/api/academic-years/$academicYearId');
  }
}

@riverpod
AdminAcademicYearRemoteDataSource adminAcademicYearRemoteDataSource(AdminAcademicYearRemoteDataSourceRef ref) {
  return AdminAcademicYearRemoteDataSource(ref.watch(dioProvider));
}
