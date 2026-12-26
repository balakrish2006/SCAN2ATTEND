import '../../data/models/faculty_dashboard_model.dart';
import '../../data/models/attendance_session_model.dart';
import '../../data/models/subject_allocation_model.dart';
import '../../data/models/create_session_request.dart';

abstract class FacultyRepository {
  Future<FacultyDashboardModel> getDashboard();
  Future<List<SubjectAllocationModel>> getActiveAllocations();
  Future<AttendanceSessionModel> getActiveSession();
  Future<AttendanceSessionModel> createSession(CreateSessionRequestModel request);
  Future<AttendanceSessionModel> closeSession(int sessionId);
  Future<Map<String, dynamic>> getAttendanceCount(int sessionId);
}
