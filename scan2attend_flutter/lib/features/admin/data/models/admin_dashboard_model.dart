// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_dashboard_model.freezed.dart';
part 'admin_dashboard_model.g.dart';

@freezed
class AdminInfoModel with _$AdminInfoModel {
  const factory AdminInfoModel({
    required String adminName,
    required String role,
    required String department,
    String? profilePhoto,
    required String email,
    String? phone,
  }) = _AdminInfoModel;

  factory AdminInfoModel.fromJson(Map<String, dynamic> json) => _$AdminInfoModelFromJson(json);
}

@freezed
class AdminSummaryCardModel with _$AdminSummaryCardModel {
  const factory AdminSummaryCardModel({
    required String title,
    required int count,
    required String icon,
  }) = _AdminSummaryCardModel;

  factory AdminSummaryCardModel.fromJson(Map<String, dynamic> json) => _$AdminSummaryCardModelFromJson(json);
}

@freezed
class AdminAttendanceSummaryModel with _$AdminAttendanceSummaryModel {
  const factory AdminAttendanceSummaryModel({
    required int studentsPresent,
    required int studentsAbsent,
    required int lateEntries,
    required double attendancePercentage,
    required int activeSessions,
    required int completedSessions,
  }) = _AdminAttendanceSummaryModel;

  factory AdminAttendanceSummaryModel.fromJson(Map<String, dynamic> json) => _$AdminAttendanceSummaryModelFromJson(json);
}

@freezed
class AdminActiveQRSessionModel with _$AdminActiveQRSessionModel {
  const factory AdminActiveQRSessionModel({
    required int sessionId,
    required String faculty,
    required String subject,
    required String department,
    required String expiryTime,
  }) = _AdminActiveQRSessionModel;

  factory AdminActiveQRSessionModel.fromJson(Map<String, dynamic> json) => _$AdminActiveQRSessionModelFromJson(json);
}

@freezed
class AdminDepartmentStatisticsModel with _$AdminDepartmentStatisticsModel {
  const factory AdminDepartmentStatisticsModel({
    required String departmentName,
    required int studentCount,
    required int facultyCount,
    required double attendancePercentage,
    required int activeSessions,
    required int lowAttendanceStudentsCount,
    required int completedSessionsToday,
  }) = _AdminDepartmentStatisticsModel;

  factory AdminDepartmentStatisticsModel.fromJson(Map<String, dynamic> json) => _$AdminDepartmentStatisticsModelFromJson(json);
}

@freezed
class AdminFacultyOverviewModel with _$AdminFacultyOverviewModel {
  const factory AdminFacultyOverviewModel({
    required String facultyName,
    required String department,
    required int todayClasses,
    required int attendanceSessionsConducted,
    required String status,
    required bool currentActiveSession,
    required double todayAttendancePercentage,
    required int classesCompleted,
    required int pendingSessions,
  }) = _AdminFacultyOverviewModel;

  factory AdminFacultyOverviewModel.fromJson(Map<String, dynamic> json) => _$AdminFacultyOverviewModelFromJson(json);
}

@freezed
class AdminStudentOverviewModel with _$AdminStudentOverviewModel {
  const factory AdminStudentOverviewModel({
    required int lowAttendanceStudentsCount,
    required int topAttendanceStudentsCount,
    required int absentTodayCount,
    required int newRegistrationsCount,
    required int inactiveStudentsCount,
    required int studentsOnLeaveCount,
  }) = _AdminStudentOverviewModel;

  factory AdminStudentOverviewModel.fromJson(Map<String, dynamic> json) => _$AdminStudentOverviewModelFromJson(json);
}

@freezed
class AdminRecentActivityModel with _$AdminRecentActivityModel {
  const factory AdminRecentActivityModel({
    required String category,
    required String title,
    required String description,
    required String time,
    required String user,
    required String priority,
  }) = _AdminRecentActivityModel;

  factory AdminRecentActivityModel.fromJson(Map<String, dynamic> json) => _$AdminRecentActivityModelFromJson(json);
}

@freezed
class AdminNotificationModel with _$AdminNotificationModel {
  const factory AdminNotificationModel({
    required String id,
    required String title,
    required String message,
    required String type,
    required String createdAt,
    @JsonKey(name: 'read') required bool isRead,
  }) = _AdminNotificationModel;

  factory AdminNotificationModel.fromJson(Map<String, dynamic> json) => _$AdminNotificationModelFromJson(json);
}

@freezed
class AdminChartPointModel with _$AdminChartPointModel {
  const factory AdminChartPointModel({
    required String xLabel,
    required double value,
  }) = _AdminChartPointModel;

  factory AdminChartPointModel.fromJson(Map<String, dynamic> json) => _$AdminChartPointModelFromJson(json);
}

@freezed
class AdminAnalyticsModel with _$AdminAnalyticsModel {
  const factory AdminAnalyticsModel({
    required List<AdminChartPointModel> attendanceTrend,
    required List<AdminChartPointModel> departmentAverages,
    required List<AdminChartPointModel> facultyPerformance,
    required List<AdminChartPointModel> studentPerformance,
    required List<AdminChartPointModel> dailyAttendanceGraphData,
  }) = _AdminAnalyticsModel;

  factory AdminAnalyticsModel.fromJson(Map<String, dynamic> json) => _$AdminAnalyticsModelFromJson(json);
}

@freezed
class AdminQuickActionModel with _$AdminQuickActionModel {
  const factory AdminQuickActionModel({
    required int id,
    required String title,
    required String icon,
    required String route,
    required bool enabled,
  }) = _AdminQuickActionModel;

  factory AdminQuickActionModel.fromJson(Map<String, dynamic> json) => _$AdminQuickActionModelFromJson(json);
}

@freezed
class AdminSystemInfoModel with _$AdminSystemInfoModel {
  const factory AdminSystemInfoModel({
    required String currentAcademicYear,
    required String currentSemester,
    required int activeQrSessionsCount,
    required bool databaseConnectivity,
    required String appVersion,
    required String serverTime,
    required int totalExportsCount,
    required int availableReportsCount,
    String? recentExportFormat,
  }) = _AdminSystemInfoModel;

  factory AdminSystemInfoModel.fromJson(Map<String, dynamic> json) => _$AdminSystemInfoModelFromJson(json);
}

@freezed
class AdminDashboardModel with _$AdminDashboardModel {
  const factory AdminDashboardModel({
    required AdminInfoModel profile,
    required List<AdminSummaryCardModel> summaryCards,
    required AdminAttendanceSummaryModel todaySummary,
    required List<AdminActiveQRSessionModel> activeSessions,
    required List<AdminDepartmentStatisticsModel> departments,
    required List<AdminFacultyOverviewModel> facultyOverview,
    required AdminStudentOverviewModel studentOverview,
    required List<AdminRecentActivityModel> recentActivities,
    required List<AdminNotificationModel> notifications,
    required AdminAnalyticsModel analytics,
    required List<AdminQuickActionModel> quickActions,
    required AdminSystemInfoModel systemInfo,
  }) = _AdminDashboardModel;

  factory AdminDashboardModel.fromJson(Map<String, dynamic> json) => _$AdminDashboardModelFromJson(json);
}
