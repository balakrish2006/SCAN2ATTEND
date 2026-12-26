import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/repositories/admin_subject_allocation_repository.dart';
import '../../../faculty/data/models/subject_allocation_model.dart';
import '../sources/admin_subject_allocation_remote_data_source.dart';

part 'admin_subject_allocation_repository_impl.g.dart';

class AdminSubjectAllocationRepositoryImpl implements AdminSubjectAllocationRepository {
  final AdminSubjectAllocationRemoteDataSource _remoteDataSource;

  AdminSubjectAllocationRepositoryImpl(this._remoteDataSource);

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
  Future<List<SubjectAllocationModel>> getAllAllocations() async {
    try {
      return await _remoteDataSource.getAllAllocations();
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<SubjectAllocationModel> getAllocationById(int id) async {
    try {
      return await _remoteDataSource.getAllocationById(id);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<SubjectAllocationModel> createAllocation(Map<String, dynamic> data) async {
    try {
      return await _remoteDataSource.createAllocation(data);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<SubjectAllocationModel> updateAllocation(int id, Map<String, dynamic> data) async {
    try {
      return await _remoteDataSource.updateAllocation(id, data);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<void> deleteAllocation(int id) async {
    try {
      await _remoteDataSource.deleteAllocation(id);
    } catch (e) {
      throw _handleException(e);
    }
  }
}

@riverpod
AdminSubjectAllocationRepository adminSubjectAllocationRepository(AdminSubjectAllocationRepositoryRef ref) {
  final remoteDataSource = ref.watch(adminSubjectAllocationRemoteDataSourceProvider);
  return AdminSubjectAllocationRepositoryImpl(remoteDataSource);
}
