import '../../data/models/student_dashboard_model.dart';
import '../../data/models/student_response.dart';
import '../../data/models/attendance_history_page_model.dart';
import '../../data/models/mark_attendance_request.dart';
import '../../data/models/attendance_response.dart';

abstract class StudentRepository {
  Future<StudentDashboardModel> getDashboard();
  Future<StudentResponseModel> getStudentProfile();
  Future<AttendanceHistoryPageModel> getAttendanceHistory({required int page, required int size});
  Future<AttendanceResponseModel> markAttendance(MarkAttendanceRequestModel request);
}
