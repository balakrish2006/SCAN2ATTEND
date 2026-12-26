import 'package:dio/dio.dart';
import '../../errors/exceptions.dart';
import '../../storage/secure_storage_service.dart';
import '../unauthorized_event_bus.dart';

class ErrorInterceptor extends Interceptor {
  final SecureStorageService _secureStorageService;
  final UnauthorizedEventBus _eventBus;

  ErrorInterceptor(this._secureStorageService, this._eventBus);

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    Exception customException;

    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        customException = NetworkException(
          message: 'Connection timed out. Please check your network connection.',
        );
        break;

      case DioExceptionType.badResponse:
        final response = err.response;
        final statusCode = response?.statusCode;
        final responseData = response?.data;
        
        String errorMessage = 'An unexpected server error occurred.';
        Map<String, dynamic>? validationErrors;

        if (responseData is Map<String, dynamic>) {
          errorMessage = responseData['message'] ?? responseData['error'] ?? errorMessage;
          if (responseData['errors'] is Map<String, dynamic>) {
            validationErrors = responseData['errors'] as Map<String, dynamic>;
          }
        }

        if (statusCode == 401) {
          // Session expired or invalid token - automatically clear security tokens
          await _secureStorageService.clearAuthData();
          _eventBus.notify(errorMessage);
          customException = AuthException(message: errorMessage);
        } else if (statusCode == 400) {
          customException = ValidationException(
            message: errorMessage,
            errors: validationErrors,
          );
        } else if (statusCode != null && statusCode >= 500) {
          customException = ServerException(
            message: errorMessage,
            statusCode: statusCode,
          );
        } else {
          customException = UnexpectedException(message: errorMessage);
        }
        break;

      default:
        customException = UnexpectedException(
          message: err.message ?? 'An unexpected error occurred.',
        );
        break;
    }

    // Pass the mapped custom exception inside a custom DioException wrapper
    // so repositories can catch it directly
    return handler.next(
      DioException(
        requestOptions: err.requestOptions,
        response: err.response,
        type: err.type,
        error: customException,
      ),
    );
  }
}
