import 'package:freezed_annotation/freezed_annotation.dart';
import 'attendance_session_model.dart';

part 'faculty_dashboard_model.freezed.dart';
part 'faculty_dashboard_model.g.dart';

@freezed
class FacultyProfileSummaryModel with _$FacultyProfileSummaryModel {
  const factory FacultyProfileSummaryModel({
    required int facultyId,
    required String facultyName,
    required String employeeId,
    required String designation,
    required String departmentName,
    required String email,
    String? phoneNumber,
  }) = _FacultyProfileSummaryModel;

  factory FacultyProfileSummaryModel.fromJson(Map<String, dynamic> json) => _$FacultyProfileSummaryModelFromJson(json);
}

@freezed
class FacultyStatisticsModel with _$FacultyStatisticsModel {
  const factory FacultyStatisticsModel({
    required int totalSubjects,
    required int totalSessions,
    required int activeSessions,
    required int openSessions,
    required int closedSessions,
    required int todaySessions,
    required int classesThisWeek,
    required int studentsPresentToday,
    required int totalStudentsCovered,
    required double averageAttendancePercentage,
  }) = _FacultyStatisticsModel;

  factory FacultyStatisticsModel.fromJson(Map<String, dynamic> json) => _$FacultyStatisticsModelFromJson(json);
}

@freezed
class FacultyUpcomingClassModel with _$FacultyUpcomingClassModel {
  const factory FacultyUpcomingClassModel({
    required String subjectCode,
    required String subjectName,
    required String sectionName,
    required String startTime,
    String? room,
    required int remainingMinutes,
  }) = _FacultyUpcomingClassModel;

  factory FacultyUpcomingClassModel.fromJson(Map<String, dynamic> json) => _$FacultyUpcomingClassModelFromJson(json);
}

@freezed
class FacultyTodayDashboardModel with _$FacultyTodayDashboardModel {
  const factory FacultyTodayDashboardModel({
    required int totalClasses,
    required int completedClasses,
    required int remainingClasses,
    AttendanceSessionModel? activeAttendanceSession,
    FacultyUpcomingClassModel? nextClass,
  }) = _FacultyTodayDashboardModel;

  factory FacultyTodayDashboardModel.fromJson(Map<String, dynamic> json) => _$FacultyTodayDashboardModelFromJson(json);
}

@freezed
class FacultyActiveSessionModel with _$FacultyActiveSessionModel {
  const factory FacultyActiveSessionModel({
    required int sessionId,
    required String subjectCode,
    required String subjectName,
    required String sectionName,
    required String startedAt,
    required int remainingMinutes,
    required int presentStudents,
    required int totalStudents,
    required double attendancePercentage,
  }) = _FacultyActiveSessionModel;

  factory FacultyActiveSessionModel.fromJson(Map<String, dynamic> json) => _$FacultyActiveSessionModelFromJson(json);
}

@freezed
class FacultySubjectDashboardModel with _$FacultySubjectDashboardModel {
  const factory FacultySubjectDashboardModel({
    required int subjectId,
    required String subjectCode,
    required String subjectName,
    required String sectionName,
    required String courseName,
    required double attendancePercentage,
    required int totalSessions,
  }) = _FacultySubjectDashboardModel;

  factory FacultySubjectDashboardModel.fromJson(Map<String, dynamic> json) => _$FacultySubjectDashboardModelFromJson(json);
}

@freezed
class FacultyNotificationModel with _$FacultyNotificationModel {
  const factory FacultyNotificationModel({
    required String id,
    required String message,
    required String type,
    required String timestamp,
  }) = _FacultyNotificationModel;

  factory FacultyNotificationModel.fromJson(Map<String, dynamic> json) => _$FacultyNotificationModelFromJson(json);
}

@freezed
class FacultyQuickActionModel with _$FacultyQuickActionModel {
  const factory FacultyQuickActionModel({
    required String title,
    required bool enabled,
    required String icon,
  }) = _FacultyQuickActionModel;

  factory FacultyQuickActionModel.fromJson(Map<String, dynamic> json) => _$FacultyQuickActionModelFromJson(json);
}

@freezed
class FacultyDashboardModel with _$FacultyDashboardModel {
  const factory FacultyDashboardModel({
    required FacultyProfileSummaryModel profile,
    required FacultyStatisticsModel statistics,
    required FacultyTodayDashboardModel today,
    FacultyActiveSessionModel? activeSession,
    required List<FacultyUpcomingClassModel> upcomingClasses,
    required List<FacultySubjectDashboardModel> subjects,
    required List<AttendanceSessionModel> recentAttendanceSessions,
    required List<FacultyNotificationModel> notifications,
    required List<FacultyQuickActionModel> quickActions,
  }) = _FacultyDashboardModel;

  factory FacultyDashboardModel.fromJson(Map<String, dynamic> json) => _$FacultyDashboardModelFromJson(json);
}
