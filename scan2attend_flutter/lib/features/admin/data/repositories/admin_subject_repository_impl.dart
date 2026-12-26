import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/repositories/admin_subject_repository.dart';
import '../models/admin_subject_model.dart';
import '../models/admin_semester_model.dart';
import '../sources/admin_subject_remote_data_source.dart';

part 'admin_subject_repository_impl.g.dart';

class AdminSubjectRepositoryImpl implements AdminSubjectRepository {
  final AdminSubjectRemoteDataSource _remoteDataSource;

  AdminSubjectRepositoryImpl(this._remoteDataSource);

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
  Future<List<AdminSubjectModel>> getAllSubjects() async {
    try {
      return await _remoteDataSource.getAllSubjects();
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AdminSubjectModel> getSubjectById(int subjectId) async {
    try {
      return await _remoteDataSource.getSubjectById(subjectId);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AdminSubjectModel> createSubject(Map<String, dynamic> data) async {
    try {
      return await _remoteDataSource.createSubject(data);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AdminSubjectModel> updateSubject(int subjectId, Map<String, dynamic> data) async {
    try {
      return await _remoteDataSource.updateSubject(subjectId, data);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<void> deleteSubject(int subjectId) async {
    try {
      await _remoteDataSource.deleteSubject(subjectId);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<List<AdminSemesterModel>> getAllSemesters() async {
    try {
      return await _remoteDataSource.getAllSemesters();
    } catch (e) {
      throw _handleException(e);
    }
  }
}

@riverpod
AdminSubjectRepository adminSubjectRepository(AdminSubjectRepositoryRef ref) {
  final remoteDataSource = ref.watch(adminSubjectRemoteDataSourceProvider);
  return AdminSubjectRepositoryImpl(remoteDataSource);
}
