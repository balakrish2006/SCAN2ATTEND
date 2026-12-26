import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/repositories/faculty_repository.dart';
import '../models/faculty_dashboard_model.dart';
import '../models/attendance_session_model.dart';
import '../models/subject_allocation_model.dart';
import '../models/create_session_request.dart';
import '../sources/faculty_remote_data_source.dart';

part 'faculty_repository_impl.g.dart';

class FacultyRepositoryImpl implements FacultyRepository {
  final FacultyRemoteDataSource _remoteDataSource;

  FacultyRepositoryImpl(this._remoteDataSource);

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
        if (msg.contains('active attendance session running')) {
          return ValidationException(message: 'You already have an active attendance session running.');
        } else if (msg.contains('after start time')) {
          return ValidationException(message: 'End time must be after start time.');
        } else if (msg.contains('allocation not found')) {
          return ValidationException(message: 'Selected subject allocation not found.');
        } else if (msg.contains('session not found')) {
          return ValidationException(message: 'Attendance session not found.');
        }

        return innerException;
      }
      return ServerException(message: e.message ?? 'An unexpected error occurred.');
    }
    return UnexpectedException(message: e.toString());
  }

  @override
  Future<FacultyDashboardModel> getDashboard() async {
    try {
      return await _remoteDataSource.getDashboard();
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<List<SubjectAllocationModel>> getActiveAllocations() async {
    try {
      return await _remoteDataSource.getActiveAllocations();
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AttendanceSessionModel> getActiveSession() async {
    try {
      return await _remoteDataSource.getActiveSession();
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AttendanceSessionModel> createSession(CreateSessionRequestModel request) async {
    try {
      return await _remoteDataSource.createSession(request);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<AttendanceSessionModel> closeSession(int sessionId) async {
    try {
      return await _remoteDataSource.closeSession(sessionId);
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<Map<String, dynamic>> getAttendanceCount(int sessionId) async {
    try {
      return await _remoteDataSource.getAttendanceCount(sessionId);
    } catch (e) {
      throw _handleException(e);
    }
  }
}

@riverpod
FacultyRepository facultyRepository(FacultyRepositoryRef ref) {
  final remoteDataSource = ref.watch(facultyRemoteDataSourceProvider);
  return FacultyRepositoryImpl(remoteDataSource);
}
