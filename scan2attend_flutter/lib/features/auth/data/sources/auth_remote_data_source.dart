import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../app/providers/global_providers.dart';
import '../models/login_request.dart';
import '../models/login_response.dart';

part 'auth_remote_data_source.g.dart';

class AuthRemoteDataSource {
  final Dio _dio;

  AuthRemoteDataSource(this._dio);

Future<LoginResponse> login(LoginRequest request) async {
  final response = await _dio.post(
    '/api/auth/login',
    data: request.toJson(),
  );

  final responseData = response.data as Map<String, dynamic>;
  final dataMap = responseData['data'] as Map<String, dynamic>;

  return LoginResponse.fromJson(dataMap);
}

  Future<void> logout() async {
    await _dio.post('/api/auth/logout');
  }

  Future<Map<String, dynamic>> verifyStudent() async {
    final response = await _dio.get('/api/students/me');
    final responseData = response.data as Map<String, dynamic>;
    return responseData['data'] as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> verifyFaculty() async {
    final response = await _dio.get('/api/faculty/me');
    final responseData = response.data as Map<String, dynamic>;
    return responseData['data'] as Map<String, dynamic>;
  }

  Future<void> verifyAdmin() async {
    await _dio.get('/api/academic-years');
  }
}

@riverpod
AuthRemoteDataSource authRemoteDataSource(AuthRemoteDataSourceRef ref) {
  final dioClient = ref.watch(dioProvider);
  return AuthRemoteDataSource(dioClient);
}
