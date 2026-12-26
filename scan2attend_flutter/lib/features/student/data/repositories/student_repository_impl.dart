import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/repositories/student_repository.dart';
import '../models/student_dashboard_model.dart';
import '../models/student_response.dart';
import '../models/attendance_history_page_model.dart';
import '../models/mark_attendance_request.dart';
import '../models/attendance_response.dart';
import '../sources/student_remote_data_source.dart';

part 'student_repository_impl.g.dart';

class StudentRepositoryImpl implements StudentRepository {
  final StudentRemoteDataSource _remoteDataSource;

  StudentRepositoryImpl(this._remoteDataSource);

  Exception _handleException(dynamic e) {
    if (e is DioException) {
      if (e.error is Exception) {
        final innerException = e.error as Exception;
        String msg = '';
        if (innerException is ValidationException) {
          msg = innerException.message;
        } else if (innerException is ServerException) {
          msg = innerException.message;
        } else if (innerException is NetworkException) {
          return NetworkException(message: 'Network connection error. Please check your internet connection and try again.');
        } else if (innerException is UnexpectedException) {
          msg = innerException.message;
        } else {
          msg = innerException.toString();
        }

        // Map backend message strings to specific user messages
        if (msg.contains('already marked')) {
          return ValidationException(message: 'You have already marked attendance for this session.');
        } else if (msg.contains('closed or expired')) {
          // Since backend throws "Session is closed or expired", we map this to expired QR code message:
          return ValidationException(message: 'This QR code has expired. Please ask the faculty for a new one.');
        } else if (msg.contains('expired')) {
          return ValidationException(message: 'This QR code has expired. Please ask the faculty for a new one.');
        } else if (msg.contains('closed')) {
          return ValidationException(message: 'This attendance session is now closed.');
        } else if (msg.contains('Invalid QR token')) {
          return ValidationException(message: 'Invalid QR code scanned. Please verify and try again.');
        } else if (msg.contains('not eligible/enrolled')) {
          return ValidationException(message: 'You are not eligible or enrolled in this class section.');
        }

        return innerException;
      }
      return ServerException(message: e.message ?? 'An unexpected error occurred.');
    }
    return UnexpectedException(message: e.toString());
  }

  @override
  Future<StudentDashboardModel> getDashboard() async {
    try {
      return await _remoteDataSource.getDashboard();
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<StudentResponseModel> getStudentProfile() async {
    try {
      return await _remoteDataSource.getStudentProfile();
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AttendanceHistoryPageModel> getAttendanceHistory({
    required int page,
    required int size,
  }) async {
    try {
      return await _remoteDataSource.getAttendanceHistory(page: page, size: size);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AttendanceResponseModel> markAttendance(MarkAttendanceRequestModel request) async {
    try {
      return await _remoteDataSource.markAttendance(request);
    } catch (e) {
      throw _handleException(e);
    }
  }
}

@riverpod
StudentRepository studentRepository(StudentRepositoryRef ref) {
  final remoteDataSource = ref.watch(studentRemoteDataSourceProvider);
  return StudentRepositoryImpl(remoteDataSource);
}
