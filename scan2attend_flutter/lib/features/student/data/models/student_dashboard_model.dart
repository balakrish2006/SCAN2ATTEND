// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'student_dashboard_model.freezed.dart';
part 'student_dashboard_model.g.dart';

@freezed
class StudentInfoModel with _$StudentInfoModel {
  const factory StudentInfoModel({
    required int studentId,
    required String studentName,
    required String registerNumber,
    required String department,
    required String course,
    required String semester,
    required String section,
    String? profilePhoto,
  }) = _StudentInfoModel;

  factory StudentInfoModel.fromJson(Map<String, dynamic> json) => _$StudentInfoModelFromJson(json);
}

@freezed
class AttendanceSummaryModel with _$AttendanceSummaryModel {
  const factory AttendanceSummaryModel({
    required double overallAttendancePercentage,
    required int presentCount,
    required int absentCount,
    required int lateCount,
    required int classesAttended,
    required int totalClasses,
    required String attendanceStatus,
  }) = _AttendanceSummaryModel;

  factory AttendanceSummaryModel.fromJson(Map<String, dynamic> json) => _$AttendanceSummaryModelFromJson(json);
}

@freezed
class TodayClassModel with _$TodayClassModel {
  const factory TodayClassModel({
    required String subject,
    required String facultyName,
    required String room,
    required String startTime,
    required String endTime,
    required String status,
  }) = _TodayClassModel;

  factory TodayClassModel.fromJson(Map<String, dynamic> json) => _$TodayClassModelFromJson(json);
}

@freezed
class RecentAttendanceModel with _$RecentAttendanceModel {
  const factory RecentAttendanceModel({
    required String date,
    required String subject,
    required String faculty,
    required String status,
    required int sessionId,
  }) = _RecentAttendanceModel;

  factory RecentAttendanceModel.fromJson(Map<String, dynamic> json) => _$RecentAttendanceModelFromJson(json);
}

@freezed
class ActiveQRSessionModel with _$ActiveQRSessionModel {
  const factory ActiveQRSessionModel({
    required int sessionId,
    required String subject,
    required String faculty,
    required String expiresAt,
    required bool canScan,
  }) = _ActiveQRSessionModel;

  factory ActiveQRSessionModel.fromJson(Map<String, dynamic> json) => _$ActiveQRSessionModelFromJson(json);
}

@freezed
class UpcomingClassModel with _$UpcomingClassModel {
  const factory UpcomingClassModel({
    required String subjectCode,
    required String subjectName,
    required String facultyName,
    required String startTime,
    required String endTime,
    required String room,
    required int remainingMinutes,
  }) = _UpcomingClassModel;

  factory UpcomingClassModel.fromJson(Map<String, dynamic> json) => _$UpcomingClassModelFromJson(json);
}

@freezed
class AcademicInfoModel with _$AcademicInfoModel {
  const factory AcademicInfoModel({
    required String currentSemester,
    required String department,
    required String course,
    required String academicYear,
    required String advisorName,
  }) = _AcademicInfoModel;

  factory AcademicInfoModel.fromJson(Map<String, dynamic> json) => _$AcademicInfoModelFromJson(json);
}

@freezed
class NotificationModel with _$NotificationModel {
  const factory NotificationModel({
    required String id,
    required String title,
    required String message,
    required String type,
    required String createdAt,
    @JsonKey(name: 'read') required bool isRead,
  }) = _NotificationModel;

  factory NotificationModel.fromJson(Map<String, dynamic> json) => _$NotificationModelFromJson(json);
}

@freezed
class DashboardStatisticsModel with _$DashboardStatisticsModel {
  const factory DashboardStatisticsModel({
    required String currentSemester,
    required int todayClassesCount,
    required int todayAttendanceCount,
    required double overallPercentage,
    required int pendingAttendanceCount,
  }) = _DashboardStatisticsModel;

  factory DashboardStatisticsModel.fromJson(Map<String, dynamic> json) => _$DashboardStatisticsModelFromJson(json);
}

@freezed
class QuickActionModel with _$QuickActionModel {
  const factory QuickActionModel({
    required String title,
    required bool enabled,
    required String icon,
  }) = _QuickActionModel;

  factory QuickActionModel.fromJson(Map<String, dynamic> json) => _$QuickActionModelFromJson(json);
}

@freezed
class StudentDashboardModel with _$StudentDashboardModel {
  const factory StudentDashboardModel({
    required StudentInfoModel profile,
    required AttendanceSummaryModel statistics,
    required List<TodayClassModel> todayClasses,
    required List<RecentAttendanceModel> recentAttendance,
    ActiveQRSessionModel? activeSession,
    required List<UpcomingClassModel> upcomingClasses,
    required AcademicInfoModel academicInfo,
    required List<NotificationModel> notifications,
    required int unreadNotificationCount,
    required DashboardStatisticsModel dashboardStats,
    required List<QuickActionModel> quickActions,
  }) = _StudentDashboardModel;

  factory StudentDashboardModel.fromJson(Map<String, dynamic> json) => _$StudentDashboardModelFromJson(json);
}
