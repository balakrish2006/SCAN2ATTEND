import '../../data/models/admin_dashboard_model.dart';

abstract class AdminRepository {
  Future<AdminDashboardModel> getDashboard();
}
