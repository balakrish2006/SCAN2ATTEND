import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/repositories/notifications_repository.dart';
import '../../../admin/data/models/admin_dashboard_model.dart';
import '../../../faculty/data/models/faculty_dashboard_model.dart';
import '../../../student/data/models/student_dashboard_model.dart';
import '../sources/notifications_remote_data_source.dart';

part 'notifications_repository_impl.g.dart';

class NotificationsRepositoryImpl implements NotificationsRepository {
  final NotificationsRemoteDataSource _remoteDataSource;

  NotificationsRepositoryImpl(this._remoteDataSource);

  Exception _handleException(dynamic e) {
    if (e is DioException) {
      if (e.response != null && e.response!.data is Map) {
        final data = e.response!.data as Map;
        final message = data['message'] as String?;
        return ServerException(
          message: message ?? 'An unexpected error occurred.',
          statusCode: e.response!.statusCode ?? 500,
        );
      }
      return ServerException(
        message: e.message ?? 'An unexpected error occurred.',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
    return UnexpectedException(message: e.toString());
  }

  @override
  Future<List<NotificationModel>> getStudentNotifications() async {
    try {
      return await _remoteDataSource.getStudentNotifications();
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<List<FacultyNotificationModel>> getFacultyNotifications() async {
    try {
      return await _remoteDataSource.getFacultyNotifications();
    } catch (e) {
      throw _handleException(e);
    }
  }

  @override
  Future<List<AdminNotificationModel>> getAdminNotifications() async {
    try {
      return await _remoteDataSource.getAdminNotifications();
    } catch (e) {
      throw _handleException(e);
    }
  }
}

@riverpod
NotificationsRepository notificationsRepository(NotificationsRepositoryRef ref) {
  final remoteDataSource = ref.watch(notificationsRemoteDataSourceProvider);
  return NotificationsRepositoryImpl(remoteDataSource);
}
