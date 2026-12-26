import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/login_request.dart';
import '../models/login_response.dart';
import '../sources/auth_remote_data_source.dart';

part 'auth_repository_impl.g.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;

  AuthRepositoryImpl(this._remoteDataSource);

  Exception _handleException(dynamic e) {
    if (e is DioException && e.error is Exception) {
      return e.error as Exception;
    }
    return Exception(e.toString());
  }

  @override
Future<LoginResponse> login(LoginRequest request) async {
  try {
    debugPrint('========== FLUTTER LOGIN START ==========');
    debugPrint('Email: ${request.email}');

    final response = await _remoteDataSource.login(request);

    debugPrint('========== FLUTTER LOGIN SUCCESS ==========');
    debugPrint('Response: $response');

    return response;
  } catch (e, stackTrace) {
    debugPrint('========== FLUTTER LOGIN ERROR ==========');
    debugPrint('Error Type: ${e.runtimeType}');
    debugPrint('Error: $e');
    debugPrint('Stack Trace: $stackTrace');

    if (e is DioException) {
      debugPrint('Dio Status Code: ${e.response?.statusCode}');
      debugPrint('Dio Response Data: ${e.response?.data}');
      debugPrint('Dio Response Headers: ${e.response?.headers}');
      debugPrint('Dio Request URL: ${e.requestOptions.uri}');
    }

    debugPrint('==========================================');

    throw _handleException(e);
  }
}

  @override
  Future<void> logout() async {
    try {
      await _remoteDataSource.logout();
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<Map<String, dynamic>> verifyStudent() async {
    try {
      return await _remoteDataSource.verifyStudent();
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<Map<String, dynamic>> verifyFaculty() async {
    try {
      return await _remoteDataSource.verifyFaculty();
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<void> verifyAdmin() async {
    try {
      await _remoteDataSource.verifyAdmin();
    } catch (e) {
      throw _handleException(e);
    }
  }
}

@riverpod
AuthRepository authRepository(AuthRepositoryRef ref) {
  final remoteDataSource = ref.watch(authRemoteDataSourceProvider);
  return AuthRepositoryImpl(remoteDataSource);
}
