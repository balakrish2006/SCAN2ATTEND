import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../core/constants/api_constants.dart';
import '../../core/network/dio_client.dart';
import '../../core/network/interceptors/auth_interceptor.dart';
import '../../core/network/interceptors/error_interceptor.dart';
import '../../core/storage/secure_storage_service.dart';
import '../../core/network/unauthorized_event_bus.dart';

part 'global_providers.g.dart';

@riverpod
FlutterSecureStorage secureStorageInstance(SecureStorageInstanceRef ref) {
  return const FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
  );
}

@riverpod
SecureStorageService secureStorageService(SecureStorageServiceRef ref) {
  final storage = ref.watch(secureStorageInstanceProvider);
  return SecureStorageService(storage);
}

@riverpod
AuthInterceptor authInterceptor(AuthInterceptorRef ref) {
  final storageService = ref.watch(secureStorageServiceProvider);
  return AuthInterceptor(storageService);
}

@riverpod
ErrorInterceptor errorInterceptor(ErrorInterceptorRef ref) {
  final storageService = ref.watch(secureStorageServiceProvider);
  final eventBus = ref.watch(unauthorizedEventBusProvider);
  return ErrorInterceptor(storageService, eventBus);
}

@riverpod
Dio dio(DioRef ref) {
  final authInterceptor = ref.watch(authInterceptorProvider);
  final errorInterceptor = ref.watch(errorInterceptorProvider);

  return createDio(
    baseUrl: ApiConstants.baseUrl,
    authInterceptor: authInterceptor,
    errorInterceptor: errorInterceptor,
  );
}
