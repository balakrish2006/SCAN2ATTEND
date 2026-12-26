import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../app/providers/global_providers.dart';
import '../../../admin/data/models/admin_dashboard_model.dart';
import '../../../faculty/data/models/faculty_dashboard_model.dart';
import '../../../student/data/models/student_dashboard_model.dart';

part 'notifications_remote_data_source.g.dart';

class NotificationsRemoteDataSource {
  final Dio _dio;

  NotificationsRemoteDataSource(this._dio);

  Future<List<NotificationModel>> getStudentNotifications() async {
    final response = await _dio.get('/api/student/dashboard');
    final responseData = response.data as Map<String, dynamic>;
    final dataMap = responseData['data'] as Map<String, dynamic>;
    final dashboard = StudentDashboardModel.fromJson(dataMap);
    return dashboard.notifications;
  }

  Future<List<FacultyNotificationModel>> getFacultyNotifications() async {
    final response = await _dio.get('/api/faculty/dashboard/notifications');
    final responseData = response.data as Map<String, dynamic>;
    final list = responseData['data'] as List;
    return list.map((item) => FacultyNotificationModel.fromJson(item as Map<String, dynamic>)).toList();
  }

  Future<List<AdminNotificationModel>> getAdminNotifications() async {
    final response = await _dio.get('/api/admin/dashboard');
    final responseData = response.data as Map<String, dynamic>;
    final dataMap = responseData['data'] as Map<String, dynamic>;
    final dashboard = AdminDashboardModel.fromJson(dataMap);
    return dashboard.notifications;
  }
}

@riverpod
NotificationsRemoteDataSource notificationsRemoteDataSource(NotificationsRemoteDataSourceRef ref) {
  final dioClient = ref.watch(dioProvider);
  return NotificationsRemoteDataSource(dioClient);
}
