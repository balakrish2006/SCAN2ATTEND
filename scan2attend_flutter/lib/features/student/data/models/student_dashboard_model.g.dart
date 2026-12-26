// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_dashboard_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StudentInfoModelImpl _$$StudentInfoModelImplFromJson(
  Map<String, dynamic> json,
) => _$StudentInfoModelImpl(
  studentId: (json['studentId'] as num).toInt(),
  studentName: json['studentName'] as String,
  registerNumber: json['registerNumber'] as String,
  department: json['department'] as String,
  course: json['course'] as String,
  semester: json['semester'] as String,
  section: json['section'] as String,
  profilePhoto: json['profilePhoto'] as String?,
);

Map<String, dynamic> _$$StudentInfoModelImplToJson(
  _$StudentInfoModelImpl instance,
) => <String, dynamic>{
  'studentId': instance.studentId,
  'studentName': instance.studentName,
  'registerNumber': instance.registerNumber,
  'department': instance.department,
  'course': instance.course,
  'semester': instance.semester,
  'section': instance.section,
  'profilePhoto': instance.profilePhoto,
};

_$AttendanceSummaryModelImpl _$$AttendanceSummaryModelImplFromJson(
  Map<String, dynamic> json,
) => _$AttendanceSummaryModelImpl(
  overallAttendancePercentage: (json['overallAttendancePercentage'] as num)
      .toDouble(),
  presentCount: (json['presentCount'] as num).toInt(),
  absentCount: (json['absentCount'] as num).toInt(),
  lateCount: (json['lateCount'] as num).toInt(),
  classesAttended: (json['classesAttended'] as num).toInt(),
  totalClasses: (json['totalClasses'] as num).toInt(),
  attendanceStatus: json['attendanceStatus'] as String,
);

Map<String, dynamic> _$$AttendanceSummaryModelImplToJson(
  _$AttendanceSummaryModelImpl instance,
) => <String, dynamic>{
  'overallAttendancePercentage': instance.overallAttendancePercentage,
  'presentCount': instance.presentCount,
  'absentCount': instance.absentCount,
  'lateCount': instance.lateCount,
  'classesAttended': instance.classesAttended,
  'totalClasses': instance.totalClasses,
  'attendanceStatus': instance.attendanceStatus,
};

_$TodayClassModelImpl _$$TodayClassModelImplFromJson(
  Map<String, dynamic> json,
) => _$TodayClassModelImpl(
  subject: json['subject'] as String,
  facultyName: json['facultyName'] as String,
  room: json['room'] as String,
  startTime: json['startTime'] as String,
  endTime: json['endTime'] as String,
  status: json['status'] as String,
);

Map<String, dynamic> _$$TodayClassModelImplToJson(
  _$TodayClassModelImpl instance,
) => <String, dynamic>{
  'subject': instance.subject,
  'facultyName': instance.facultyName,
  'room': instance.room,
  'startTime': instance.startTime,
  'endTime': instance.endTime,
  'status': instance.status,
};

_$RecentAttendanceModelImpl _$$RecentAttendanceModelImplFromJson(
  Map<String, dynamic> json,
) => _$RecentAttendanceModelImpl(
  date: json['date'] as String,
  subject: json['subject'] as String,
  faculty: json['faculty'] as String,
  status: json['status'] as String,
  sessionId: (json['sessionId'] as num).toInt(),
);

Map<String, dynamic> _$$RecentAttendanceModelImplToJson(
  _$RecentAttendanceModelImpl instance,
) => <String, dynamic>{
  'date': instance.date,
  'subject': instance.subject,
  'faculty': instance.faculty,
  'status': instance.status,
  'sessionId': instance.sessionId,
};

_$ActiveQRSessionModelImpl _$$ActiveQRSessionModelImplFromJson(
  Map<String, dynamic> json,
) => _$ActiveQRSessionModelImpl(
  sessionId: (json['sessionId'] as num).toInt(),
  subject: json['subject'] as String,
  faculty: json['faculty'] as String,
  expiresAt: json['expiresAt'] as String,
  canScan: json['canScan'] as bool,
);

Map<String, dynamic> _$$ActiveQRSessionModelImplToJson(
  _$ActiveQRSessionModelImpl instance,
) => <String, dynamic>{
  'sessionId': instance.sessionId,
  'subject': instance.subject,
  'faculty': instance.faculty,
  'expiresAt': instance.expiresAt,
  'canScan': instance.canScan,
};

_$UpcomingClassModelImpl _$$UpcomingClassModelImplFromJson(
  Map<String, dynamic> json,
) => _$UpcomingClassModelImpl(
  subjectCode: json['subjectCode'] as String,
  subjectName: json['subjectName'] as String,
  facultyName: json['facultyName'] as String,
  startTime: json['startTime'] as String,
  endTime: json['endTime'] as String,
  room: json['room'] as String,
  remainingMinutes: (json['remainingMinutes'] as num).toInt(),
);

Map<String, dynamic> _$$UpcomingClassModelImplToJson(
  _$UpcomingClassModelImpl instance,
) => <String, dynamic>{
  'subjectCode': instance.subjectCode,
  'subjectName': instance.subjectName,
  'facultyName': instance.facultyName,
  'startTime': instance.startTime,
  'endTime': instance.endTime,
  'room': instance.room,
  'remainingMinutes': instance.remainingMinutes,
};

_$AcademicInfoModelImpl _$$AcademicInfoModelImplFromJson(
  Map<String, dynamic> json,
) => _$AcademicInfoModelImpl(
  currentSemester: json['currentSemester'] as String,
  department: json['department'] as String,
  course: json['course'] as String,
  academicYear: json['academicYear'] as String,
  advisorName: json['advisorName'] as String,
);

Map<String, dynamic> _$$AcademicInfoModelImplToJson(
  _$AcademicInfoModelImpl instance,
) => <String, dynamic>{
  'currentSemester': instance.currentSemester,
  'department': instance.department,
  'course': instance.course,
  'academicYear': instance.academicYear,
  'advisorName': instance.advisorName,
};

_$NotificationModelImpl _$$NotificationModelImplFromJson(
  Map<String, dynamic> json,
) => _$NotificationModelImpl(
  id: json['id'] as String,
  title: json['title'] as String,
  message: json['message'] as String,
  type: json['type'] as String,
  createdAt: json['createdAt'] as String,
  isRead: json['read'] as bool,
);

Map<String, dynamic> _$$NotificationModelImplToJson(
  _$NotificationModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'message': instance.message,
  'type': instance.type,
  'createdAt': instance.createdAt,
  'read': instance.isRead,
};

_$DashboardStatisticsModelImpl _$$DashboardStatisticsModelImplFromJson(
  Map<String, dynamic> json,
) => _$DashboardStatisticsModelImpl(
  currentSemester: json['currentSemester'] as String,
  todayClassesCount: (json['todayClassesCount'] as num).toInt(),
  todayAttendanceCount: (json['todayAttendanceCount'] as num).toInt(),
  overallPercentage: (json['overallPercentage'] as num).toDouble(),
  pendingAttendanceCount: (json['pendingAttendanceCount'] as num).toInt(),
);

Map<String, dynamic> _$$DashboardStatisticsModelImplToJson(
  _$DashboardStatisticsModelImpl instance,
) => <String, dynamic>{
  'currentSemester': instance.currentSemester,
  'todayClassesCount': instance.todayClassesCount,
  'todayAttendanceCount': instance.todayAttendanceCount,
  'overallPercentage': instance.overallPercentage,
  'pendingAttendanceCount': instance.pendingAttendanceCount,
};

_$QuickActionModelImpl _$$QuickActionModelImplFromJson(
  Map<String, dynamic> json,
) => _$QuickActionModelImpl(
  title: json['title'] as String,
  enabled: json['enabled'] as bool,
  icon: json['icon'] as String,
);

Map<String, dynamic> _$$QuickActionModelImplToJson(
  _$QuickActionModelImpl instance,
) => <String, dynamic>{
  'title': instance.title,
  'enabled': instance.enabled,
  'icon': instance.icon,
};

_$StudentDashboardModelImpl _$$StudentDashboardModelImplFromJson(
  Map<String, dynamic> json,
) => _$StudentDashboardModelImpl(
  profile: StudentInfoModel.fromJson(json['profile'] as Map<String, dynamic>),
  statistics: AttendanceSummaryModel.fromJson(
    json['statistics'] as Map<String, dynamic>,
  ),
  todayClasses: (json['todayClasses'] as List<dynamic>)
      .map((e) => TodayClassModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  recentAttendance: (json['recentAttendance'] as List<dynamic>)
      .map((e) => RecentAttendanceModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  activeSession: json['activeSession'] == null
      ? null
      : ActiveQRSessionModel.fromJson(
          json['activeSession'] as Map<String, dynamic>,
        ),
  upcomingClasses: (json['upcomingClasses'] as List<dynamic>)
      .map((e) => UpcomingClassModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  academicInfo: AcademicInfoModel.fromJson(
    json['academicInfo'] as Map<String, dynamic>,
  ),
  notifications: (json['notifications'] as List<dynamic>)
      .map((e) => NotificationModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  unreadNotificationCount: (json['unreadNotificationCount'] as num).toInt(),
  dashboardStats: DashboardStatisticsModel.fromJson(
    json['dashboardStats'] as Map<String, dynamic>,
  ),
  quickActions: (json['quickActions'] as List<dynamic>)
      .map((e) => QuickActionModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$$StudentDashboardModelImplToJson(
  _$StudentDashboardModelImpl instance,
) => <String, dynamic>{
  'profile': instance.profile,
  'statistics': instance.statistics,
  'todayClasses': instance.todayClasses,
  'recentAttendance': instance.recentAttendance,
  'activeSession': instance.activeSession,
  'upcomingClasses': instance.upcomingClasses,
  'academicInfo': instance.academicInfo,
  'notifications': instance.notifications,
  'unreadNotificationCount': instance.unreadNotificationCount,
  'dashboardStats': instance.dashboardStats,
  'quickActions': instance.quickActions,
};
