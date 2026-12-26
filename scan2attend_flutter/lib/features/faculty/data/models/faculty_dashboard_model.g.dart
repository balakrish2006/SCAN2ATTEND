// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'faculty_dashboard_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FacultyProfileSummaryModelImpl _$$FacultyProfileSummaryModelImplFromJson(
  Map<String, dynamic> json,
) => _$FacultyProfileSummaryModelImpl(
  facultyId: (json['facultyId'] as num).toInt(),
  facultyName: json['facultyName'] as String,
  employeeId: json['employeeId'] as String,
  designation: json['designation'] as String,
  departmentName: json['departmentName'] as String,
  email: json['email'] as String,
  phoneNumber: json['phoneNumber'] as String?,
);

Map<String, dynamic> _$$FacultyProfileSummaryModelImplToJson(
  _$FacultyProfileSummaryModelImpl instance,
) => <String, dynamic>{
  'facultyId': instance.facultyId,
  'facultyName': instance.facultyName,
  'employeeId': instance.employeeId,
  'designation': instance.designation,
  'departmentName': instance.departmentName,
  'email': instance.email,
  'phoneNumber': instance.phoneNumber,
};

_$FacultyStatisticsModelImpl _$$FacultyStatisticsModelImplFromJson(
  Map<String, dynamic> json,
) => _$FacultyStatisticsModelImpl(
  totalSubjects: (json['totalSubjects'] as num).toInt(),
  totalSessions: (json['totalSessions'] as num).toInt(),
  activeSessions: (json['activeSessions'] as num).toInt(),
  openSessions: (json['openSessions'] as num).toInt(),
  closedSessions: (json['closedSessions'] as num).toInt(),
  todaySessions: (json['todaySessions'] as num).toInt(),
  classesThisWeek: (json['classesThisWeek'] as num).toInt(),
  studentsPresentToday: (json['studentsPresentToday'] as num).toInt(),
  totalStudentsCovered: (json['totalStudentsCovered'] as num).toInt(),
  averageAttendancePercentage: (json['averageAttendancePercentage'] as num)
      .toDouble(),
);

Map<String, dynamic> _$$FacultyStatisticsModelImplToJson(
  _$FacultyStatisticsModelImpl instance,
) => <String, dynamic>{
  'totalSubjects': instance.totalSubjects,
  'totalSessions': instance.totalSessions,
  'activeSessions': instance.activeSessions,
  'openSessions': instance.openSessions,
  'closedSessions': instance.closedSessions,
  'todaySessions': instance.todaySessions,
  'classesThisWeek': instance.classesThisWeek,
  'studentsPresentToday': instance.studentsPresentToday,
  'totalStudentsCovered': instance.totalStudentsCovered,
  'averageAttendancePercentage': instance.averageAttendancePercentage,
};

_$FacultyUpcomingClassModelImpl _$$FacultyUpcomingClassModelImplFromJson(
  Map<String, dynamic> json,
) => _$FacultyUpcomingClassModelImpl(
  subjectCode: json['subjectCode'] as String,
  subjectName: json['subjectName'] as String,
  sectionName: json['sectionName'] as String,
  startTime: json['startTime'] as String,
  room: json['room'] as String?,
  remainingMinutes: (json['remainingMinutes'] as num).toInt(),
);

Map<String, dynamic> _$$FacultyUpcomingClassModelImplToJson(
  _$FacultyUpcomingClassModelImpl instance,
) => <String, dynamic>{
  'subjectCode': instance.subjectCode,
  'subjectName': instance.subjectName,
  'sectionName': instance.sectionName,
  'startTime': instance.startTime,
  'room': instance.room,
  'remainingMinutes': instance.remainingMinutes,
};

_$FacultyTodayDashboardModelImpl _$$FacultyTodayDashboardModelImplFromJson(
  Map<String, dynamic> json,
) => _$FacultyTodayDashboardModelImpl(
  totalClasses: (json['totalClasses'] as num).toInt(),
  completedClasses: (json['completedClasses'] as num).toInt(),
  remainingClasses: (json['remainingClasses'] as num).toInt(),
  activeAttendanceSession: json['activeAttendanceSession'] == null
      ? null
      : AttendanceSessionModel.fromJson(
          json['activeAttendanceSession'] as Map<String, dynamic>,
        ),
  nextClass: json['nextClass'] == null
      ? null
      : FacultyUpcomingClassModel.fromJson(
          json['nextClass'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$$FacultyTodayDashboardModelImplToJson(
  _$FacultyTodayDashboardModelImpl instance,
) => <String, dynamic>{
  'totalClasses': instance.totalClasses,
  'completedClasses': instance.completedClasses,
  'remainingClasses': instance.remainingClasses,
  'activeAttendanceSession': instance.activeAttendanceSession,
  'nextClass': instance.nextClass,
};

_$FacultyActiveSessionModelImpl _$$FacultyActiveSessionModelImplFromJson(
  Map<String, dynamic> json,
) => _$FacultyActiveSessionModelImpl(
  sessionId: (json['sessionId'] as num).toInt(),
  subjectCode: json['subjectCode'] as String,
  subjectName: json['subjectName'] as String,
  sectionName: json['sectionName'] as String,
  startedAt: json['startedAt'] as String,
  remainingMinutes: (json['remainingMinutes'] as num).toInt(),
  presentStudents: (json['presentStudents'] as num).toInt(),
  totalStudents: (json['totalStudents'] as num).toInt(),
  attendancePercentage: (json['attendancePercentage'] as num).toDouble(),
);

Map<String, dynamic> _$$FacultyActiveSessionModelImplToJson(
  _$FacultyActiveSessionModelImpl instance,
) => <String, dynamic>{
  'sessionId': instance.sessionId,
  'subjectCode': instance.subjectCode,
  'subjectName': instance.subjectName,
  'sectionName': instance.sectionName,
  'startedAt': instance.startedAt,
  'remainingMinutes': instance.remainingMinutes,
  'presentStudents': instance.presentStudents,
  'totalStudents': instance.totalStudents,
  'attendancePercentage': instance.attendancePercentage,
};

_$FacultySubjectDashboardModelImpl _$$FacultySubjectDashboardModelImplFromJson(
  Map<String, dynamic> json,
) => _$FacultySubjectDashboardModelImpl(
  subjectId: (json['subjectId'] as num).toInt(),
  subjectCode: json['subjectCode'] as String,
  subjectName: json['subjectName'] as String,
  sectionName: json['sectionName'] as String,
  courseName: json['courseName'] as String,
  attendancePercentage: (json['attendancePercentage'] as num).toDouble(),
  totalSessions: (json['totalSessions'] as num).toInt(),
);

Map<String, dynamic> _$$FacultySubjectDashboardModelImplToJson(
  _$FacultySubjectDashboardModelImpl instance,
) => <String, dynamic>{
  'subjectId': instance.subjectId,
  'subjectCode': instance.subjectCode,
  'subjectName': instance.subjectName,
  'sectionName': instance.sectionName,
  'courseName': instance.courseName,
  'attendancePercentage': instance.attendancePercentage,
  'totalSessions': instance.totalSessions,
};

_$FacultyNotificationModelImpl _$$FacultyNotificationModelImplFromJson(
  Map<String, dynamic> json,
) => _$FacultyNotificationModelImpl(
  id: json['id'] as String,
  message: json['message'] as String,
  type: json['type'] as String,
  timestamp: json['timestamp'] as String,
);

Map<String, dynamic> _$$FacultyNotificationModelImplToJson(
  _$FacultyNotificationModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'message': instance.message,
  'type': instance.type,
  'timestamp': instance.timestamp,
};

_$FacultyQuickActionModelImpl _$$FacultyQuickActionModelImplFromJson(
  Map<String, dynamic> json,
) => _$FacultyQuickActionModelImpl(
  title: json['title'] as String,
  enabled: json['enabled'] as bool,
  icon: json['icon'] as String,
);

Map<String, dynamic> _$$FacultyQuickActionModelImplToJson(
  _$FacultyQuickActionModelImpl instance,
) => <String, dynamic>{
  'title': instance.title,
  'enabled': instance.enabled,
  'icon': instance.icon,
};

_$FacultyDashboardModelImpl _$$FacultyDashboardModelImplFromJson(
  Map<String, dynamic> json,
) => _$FacultyDashboardModelImpl(
  profile: FacultyProfileSummaryModel.fromJson(
    json['profile'] as Map<String, dynamic>,
  ),
  statistics: FacultyStatisticsModel.fromJson(
    json['statistics'] as Map<String, dynamic>,
  ),
  today: FacultyTodayDashboardModel.fromJson(
    json['today'] as Map<String, dynamic>,
  ),
  activeSession: json['activeSession'] == null
      ? null
      : FacultyActiveSessionModel.fromJson(
          json['activeSession'] as Map<String, dynamic>,
        ),
  upcomingClasses: (json['upcomingClasses'] as List<dynamic>)
      .map((e) => FacultyUpcomingClassModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  subjects: (json['subjects'] as List<dynamic>)
      .map(
        (e) => FacultySubjectDashboardModel.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  recentAttendanceSessions: (json['recentAttendanceSessions'] as List<dynamic>)
      .map((e) => AttendanceSessionModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  notifications: (json['notifications'] as List<dynamic>)
      .map((e) => FacultyNotificationModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  quickActions: (json['quickActions'] as List<dynamic>)
      .map((e) => FacultyQuickActionModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$$FacultyDashboardModelImplToJson(
  _$FacultyDashboardModelImpl instance,
) => <String, dynamic>{
  'profile': instance.profile,
  'statistics': instance.statistics,
  'today': instance.today,
  'activeSession': instance.activeSession,
  'upcomingClasses': instance.upcomingClasses,
  'subjects': instance.subjects,
  'recentAttendanceSessions': instance.recentAttendanceSessions,
  'notifications': instance.notifications,
  'quickActions': instance.quickActions,
};
