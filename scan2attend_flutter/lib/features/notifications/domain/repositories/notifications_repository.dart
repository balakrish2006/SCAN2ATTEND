import '../../../admin/data/models/admin_dashboard_model.dart';
import '../../../faculty/data/models/faculty_dashboard_model.dart';
import '../../../student/data/models/student_dashboard_model.dart';

abstract class NotificationsRepository {
  Future<List<NotificationModel>> getStudentNotifications();
  Future<List<FacultyNotificationModel>> getFacultyNotifications();
  Future<List<AdminNotificationModel>> getAdminNotifications();
}
