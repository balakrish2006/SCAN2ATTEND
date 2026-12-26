import '../../data/models/admin_reports_model.dart';

abstract class AdminReportsRepository {
  Future<StudentAttendanceReportModel> getStudentReport(int studentId);
  Future<FacultyAttendanceReportModel> getFacultyReport(int facultyId);
  Future<SubjectAttendanceReportModel> getSubjectReport(int subjectId);
  Future<CourseAttendanceReportModel> getCourseReport(int courseId);
  Future<DepartmentAttendanceReportModel> getDepartmentReport(int departmentId);
  Future<AcademicYearAttendanceReportModel> getAcademicYearReport(int academicYearId);
  Future<DateRangeAttendanceReportModel> getDateRangeReport(String startDate, String endDate);
  Future<AttendanceSummaryModel> getSessionSummary(int sessionId);
  Future<List<AttendanceSessionResponseModel>> getSessionsByAcademicYear(int academicYearId);
}
