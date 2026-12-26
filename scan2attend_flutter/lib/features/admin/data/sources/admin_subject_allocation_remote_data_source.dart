import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../app/providers/global_providers.dart';
import '../../../faculty/data/models/subject_allocation_model.dart';

part 'admin_subject_allocation_remote_data_source.g.dart';

class AdminSubjectAllocationRemoteDataSource {
  final Dio _dio;

  AdminSubjectAllocationRemoteDataSource(this._dio);

  Future<List<SubjectAllocationModel>> getAllAllocations() async {
    final response = await _dio.get('/api/subject-allocations');
    final responseData = response.data as Map<String, dynamic>;
    final list = responseData['data'] as List<dynamic>;
    return list.map((e) => SubjectAllocationModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<SubjectAllocationModel> getAllocationById(int id) async {
    final response = await _dio.get('/api/subject-allocations/$id');
    final responseData = response.data as Map<String, dynamic>;
    return SubjectAllocationModel.fromJson(responseData['data'] as Map<String, dynamic>);
  }

  Future<SubjectAllocationModel> createAllocation(Map<String, dynamic> data) async {
    final response = await _dio.post('/api/subject-allocations', data: data);
    final responseData = response.data as Map<String, dynamic>;
    return SubjectAllocationModel.fromJson(responseData['data'] as Map<String, dynamic>);
  }

  Future<SubjectAllocationModel> updateAllocation(int id, Map<String, dynamic> data) async {
    final response = await _dio.put('/api/subject-allocations/$id', data: data);
    final responseData = response.data as Map<String, dynamic>;
    return SubjectAllocationModel.fromJson(responseData['data'] as Map<String, dynamic>);
  }

  Future<void> deleteAllocation(int id) async {
    await _dio.delete('/api/subject-allocations/$id');
  }
}

@riverpod
AdminSubjectAllocationRemoteDataSource adminSubjectAllocationRemoteDataSource(
    AdminSubjectAllocationRemoteDataSourceRef ref) {
  return AdminSubjectAllocationRemoteDataSource(ref.watch(dioProvider));
}
