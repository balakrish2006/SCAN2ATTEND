// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_dashboard_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdminInfoModelImpl _$$AdminInfoModelImplFromJson(Map<String, dynamic> json) =>
    _$AdminInfoModelImpl(
      adminName: json['adminName'] as String,
      role: json['role'] as String,
      department: json['department'] as String,
      profilePhoto: json['profilePhoto'] as String?,
      email: json['email'] as String,
      phone: json['phone'] as String?,
    );

Map<String, dynamic> _$$AdminInfoModelImplToJson(
  _$AdminInfoModelImpl instance,
) => <String, dynamic>{
  'adminName': instance.adminName,
  'role': instance.role,
  'department': instance.department,
  'profilePhoto': instance.profilePhoto,
  'email': instance.email,
  'phone': instance.phone,
};

_$AdminSummaryCardModelImpl _$$AdminSummaryCardModelImplFromJson(
  Map<String, dynamic> json,
) => _$AdminSummaryCardModelImpl(
  title: json['title'] as String,
  count: (json['count'] as num).toInt(),
  icon: json['icon'] as String,
);

Map<String, dynamic> _$$AdminSummaryCardModelImplToJson(
  _$AdminSummaryCardModelImpl instance,
) => <String, dynamic>{
  'title': instance.title,
  'count': instance.count,
  'icon': instance.icon,
};

_$AdminAttendanceSummaryModelImpl _$$AdminAttendanceSummaryModelImplFromJson(
  Map<String, dynamic> json,
) => _$AdminAttendanceSummaryModelImpl(
  studentsPresent: (json['studentsPresent'] as num).toInt(),
  studentsAbsent: (json['studentsAbsent'] as num).toInt(),
  lateEntries: (json['lateEntries'] as num).toInt(),
  attendancePercentage: (json['attendancePercentage'] as num).toDouble(),
  activeSessions: (json['activeSessions'] as num).toInt(),
  completedSessions: (json['completedSessions'] as num).toInt(),
);

Map<String, dynamic> _$$AdminAttendanceSummaryModelImplToJson(
  _$AdminAttendanceSummaryModelImpl instance,
) => <String, dynamic>{
  'studentsPresent': instance.studentsPresent,
  'studentsAbsent': instance.studentsAbsent,
  'lateEntries': instance.lateEntries,
  'attendancePercentage': instance.attendancePercentage,
  'activeSessions': instance.activeSessions,
  'completedSessions': instance.completedSessions,
};

_$AdminActiveQRSessionModelImpl _$$AdminActiveQRSessionModelImplFromJson(
  Map<String, dynamic> json,
) => _$AdminActiveQRSessionModelImpl(
  sessionId: (json['sessionId'] as num).toInt(),
  faculty: json['faculty'] as String,
  subject: json['subject'] as String,
  department: json['department'] as String,
  expiryTime: json['expiryTime'] as String,
);

Map<String, dynamic> _$$AdminActiveQRSessionModelImplToJson(
  _$AdminActiveQRSessionModelImpl instance,
) => <String, dynamic>{
  'sessionId': instance.sessionId,
  'faculty': instance.faculty,
  'subject': instance.subject,
  'department': instance.department,
  'expiryTime': instance.expiryTime,
};

_$AdminDepartmentStatisticsModelImpl
_$$AdminDepartmentStatisticsModelImplFromJson(Map<String, dynamic> json) =>
    _$AdminDepartmentStatisticsModelImpl(
      departmentName: json['departmentName'] as String,
      studentCount: (json['studentCount'] as num).toInt(),
      facultyCount: (json['facultyCount'] as num).toInt(),
      attendancePercentage: (json['attendancePercentage'] as num).toDouble(),
      activeSessions: (json['activeSessions'] as num).toInt(),
      lowAttendanceStudentsCount: (json['lowAttendanceStudentsCount'] as num)
          .toInt(),
      completedSessionsToday: (json['completedSessionsToday'] as num).toInt(),
    );

Map<String, dynamic> _$$AdminDepartmentStatisticsModelImplToJson(
  _$AdminDepartmentStatisticsModelImpl instance,
) => <String, dynamic>{
  'departmentName': instance.departmentName,
  'studentCount': instance.studentCount,
  'facultyCount': instance.facultyCount,
  'attendancePercentage': instance.attendancePercentage,
  'activeSessions': instance.activeSessions,
  'lowAttendanceStudentsCount': instance.lowAttendanceStudentsCount,
  'completedSessionsToday': instance.completedSessionsToday,
};

_$AdminFacultyOverviewModelImpl _$$AdminFacultyOverviewModelImplFromJson(
  Map<String, dynamic> json,
) => _$AdminFacultyOverviewModelImpl(
  facultyName: json['facultyName'] as String,
  department: json['department'] as String,
  todayClasses: (json['todayClasses'] as num).toInt(),
  attendanceSessionsConducted: (json['attendanceSessionsConducted'] as num)
      .toInt(),
  status: json['status'] as String,
  currentActiveSession: json['currentActiveSession'] as bool,
  todayAttendancePercentage: (json['todayAttendancePercentage'] as num)
      .toDouble(),
  classesCompleted: (json['classesCompleted'] as num).toInt(),
  pendingSessions: (json['pendingSessions'] as num).toInt(),
);

Map<String, dynamic> _$$AdminFacultyOverviewModelImplToJson(
  _$AdminFacultyOverviewModelImpl instance,
) => <String, dynamic>{
  'facultyName': instance.facultyName,
  'department': instance.department,
  'todayClasses': instance.todayClasses,
  'attendanceSessionsConducted': instance.attendanceSessionsConducted,
  'status': instance.status,
  'currentActiveSession': instance.currentActiveSession,
  'todayAttendancePercentage': instance.todayAttendancePercentage,
  'classesCompleted': instance.classesCompleted,
  'pendingSessions': instance.pendingSessions,
};

_$AdminStudentOverviewModelImpl _$$AdminStudentOverviewModelImplFromJson(
  Map<String, dynamic> json,
) => _$AdminStudentOverviewModelImpl(
  lowAttendanceStudentsCount: (json['lowAttendanceStudentsCount'] as num)
      .toInt(),
  topAttendanceStudentsCount: (json['topAttendanceStudentsCount'] as num)
      .toInt(),
  absentTodayCount: (json['absentTodayCount'] as num).toInt(),
  newRegistrationsCount: (json['newRegistrationsCount'] as num).toInt(),
  inactiveStudentsCount: (json['inactiveStudentsCount'] as num).toInt(),
  studentsOnLeaveCount: (json['studentsOnLeaveCount'] as num).toInt(),
);

Map<String, dynamic> _$$AdminStudentOverviewModelImplToJson(
  _$AdminStudentOverviewModelImpl instance,
) => <String, dynamic>{
  'lowAttendanceStudentsCount': instance.lowAttendanceStudentsCount,
  'topAttendanceStudentsCount': instance.topAttendanceStudentsCount,
  'absentTodayCount': instance.absentTodayCount,
  'newRegistrationsCount': instance.newRegistrationsCount,
  'inactiveStudentsCount': instance.inactiveStudentsCount,
  'studentsOnLeaveCount': instance.studentsOnLeaveCount,
};

_$AdminRecentActivityModelImpl _$$AdminRecentActivityModelImplFromJson(
  Map<String, dynamic> json,
) => _$AdminRecentActivityModelImpl(
  category: json['category'] as String,
  title: json['title'] as String,
  description: json['description'] as String,
  time: json['time'] as String,
  user: json['user'] as String,
  priority: json['priority'] as String,
);

Map<String, dynamic> _$$AdminRecentActivityModelImplToJson(
  _$AdminRecentActivityModelImpl instance,
) => <String, dynamic>{
  'category': instance.category,
  'title': instance.title,
  'description': instance.description,
  'time': instance.time,
  'user': instance.user,
  'priority': instance.priority,
};

_$AdminNotificationModelImpl _$$AdminNotificationModelImplFromJson(
  Map<String, dynamic> json,
) => _$AdminNotificationModelImpl(
  id: json['id'] as String,
  title: json['title'] as String,
  message: json['message'] as String,
  type: json['type'] as String,
  createdAt: json['createdAt'] as String,
  isRead: json['read'] as bool,
);

Map<String, dynamic> _$$AdminNotificationModelImplToJson(
  _$AdminNotificationModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'message': instance.message,
  'type': instance.type,
  'createdAt': instance.createdAt,
  'read': instance.isRead,
};

_$AdminChartPointModelImpl _$$AdminChartPointModelImplFromJson(
  Map<String, dynamic> json,
) => _$AdminChartPointModelImpl(
  xLabel: json['xLabel'] as String,
  value: (json['value'] as num).toDouble(),
);

Map<String, dynamic> _$$AdminChartPointModelImplToJson(
  _$AdminChartPointModelImpl instance,
) => <String, dynamic>{'xLabel': instance.xLabel, 'value': instance.value};

_$AdminAnalyticsModelImpl _$$AdminAnalyticsModelImplFromJson(
  Map<String, dynamic> json,
) => _$AdminAnalyticsModelImpl(
  attendanceTrend: (json['attendanceTrend'] as List<dynamic>)
      .map((e) => AdminChartPointModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  departmentAverages: (json['departmentAverages'] as List<dynamic>)
      .map((e) => AdminChartPointModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  facultyPerformance: (json['facultyPerformance'] as List<dynamic>)
      .map((e) => AdminChartPointModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  studentPerformance: (json['studentPerformance'] as List<dynamic>)
      .map((e) => AdminChartPointModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  dailyAttendanceGraphData: (json['dailyAttendanceGraphData'] as List<dynamic>)
      .map((e) => AdminChartPointModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$$AdminAnalyticsModelImplToJson(
  _$AdminAnalyticsModelImpl instance,
) => <String, dynamic>{
  'attendanceTrend': instance.attendanceTrend,
  'departmentAverages': instance.departmentAverages,
  'facultyPerformance': instance.facultyPerformance,
  'studentPerformance': instance.studentPerformance,
  'dailyAttendanceGraphData': instance.dailyAttendanceGraphData,
};

_$AdminQuickActionModelImpl _$$AdminQuickActionModelImplFromJson(
  Map<String, dynamic> json,
) => _$AdminQuickActionModelImpl(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  icon: json['icon'] as String,
  route: json['route'] as String,
  enabled: json['enabled'] as bool,
);

Map<String, dynamic> _$$AdminQuickActionModelImplToJson(
  _$AdminQuickActionModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'icon': instance.icon,
  'route': instance.route,
  'enabled': instance.enabled,
};

_$AdminSystemInfoModelImpl _$$AdminSystemInfoModelImplFromJson(
  Map<String, dynamic> json,
) => _$AdminSystemInfoModelImpl(
  currentAcademicYear: json['currentAcademicYear'] as String,
  currentSemester: json['currentSemester'] as String,
  activeQrSessionsCount: (json['activeQrSessionsCount'] as num).toInt(),
  databaseConnectivity: json['databaseConnectivity'] as bool,
  appVersion: json['appVersion'] as String,
  serverTime: json['serverTime'] as String,
  totalExportsCount: (json['totalExportsCount'] as num).toInt(),
  availableReportsCount: (json['availableReportsCount'] as num).toInt(),
  recentExportFormat: json['recentExportFormat'] as String?,
);

Map<String, dynamic> _$$AdminSystemInfoModelImplToJson(
  _$AdminSystemInfoModelImpl instance,
) => <String, dynamic>{
  'currentAcademicYear': instance.currentAcademicYear,
  'currentSemester': instance.currentSemester,
  'activeQrSessionsCount': instance.activeQrSessionsCount,
  'databaseConnectivity': instance.databaseConnectivity,
  'appVersion': instance.appVersion,
  'serverTime': instance.serverTime,
  'totalExportsCount': instance.totalExportsCount,
  'availableReportsCount': instance.availableReportsCount,
  'recentExportFormat': instance.recentExportFormat,
};

_$AdminDashboardModelImpl _$$AdminDashboardModelImplFromJson(
  Map<String, dynamic> json,
) => _$AdminDashboardModelImpl(
  profile: AdminInfoModel.fromJson(json['profile'] as Map<String, dynamic>),
  summaryCards: (json['summaryCards'] as List<dynamic>)
      .map((e) => AdminSummaryCardModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  todaySummary: AdminAttendanceSummaryModel.fromJson(
    json['todaySummary'] as Map<String, dynamic>,
  ),
  activeSessions: (json['activeSessions'] as List<dynamic>)
      .map((e) => AdminActiveQRSessionModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  departments: (json['departments'] as List<dynamic>)
      .map(
        (e) =>
            AdminDepartmentStatisticsModel.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  facultyOverview: (json['facultyOverview'] as List<dynamic>)
      .map((e) => AdminFacultyOverviewModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  studentOverview: AdminStudentOverviewModel.fromJson(
    json['studentOverview'] as Map<String, dynamic>,
  ),
  recentActivities: (json['recentActivities'] as List<dynamic>)
      .map((e) => AdminRecentActivityModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  notifications: (json['notifications'] as List<dynamic>)
      .map((e) => AdminNotificationModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  analytics: AdminAnalyticsModel.fromJson(
    json['analytics'] as Map<String, dynamic>,
  ),
  quickActions: (json['quickActions'] as List<dynamic>)
      .map((e) => AdminQuickActionModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  systemInfo: AdminSystemInfoModel.fromJson(
    json['systemInfo'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$$AdminDashboardModelImplToJson(
  _$AdminDashboardModelImpl instance,
) => <String, dynamic>{
  'profile': instance.profile,
  'summaryCards': instance.summaryCards,
  'todaySummary': instance.todaySummary,
  'activeSessions': instance.activeSessions,
  'departments': instance.departments,
  'facultyOverview': instance.facultyOverview,
  'studentOverview': instance.studentOverview,
  'recentActivities': instance.recentActivities,
  'notifications': instance.notifications,
  'analytics': instance.analytics,
  'quickActions': instance.quickActions,
  'systemInfo': instance.systemInfo,
};
