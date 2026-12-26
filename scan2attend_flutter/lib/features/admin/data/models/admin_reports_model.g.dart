// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_reports_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StudentAttendanceReportModelImpl _$$StudentAttendanceReportModelImplFromJson(
  Map<String, dynamic> json,
) => _$StudentAttendanceReportModelImpl(
  studentId: (json['studentId'] as num).toInt(),
  studentName: json['studentName'] as String,
  registerNumber: json['registerNumber'] as String,
  course: json['course'] as String,
  department: json['department'] as String,
  semester: json['semester'] as String,
  section: json['section'] as String,
  academicYear: json['academicYear'] as String,
  totalClasses: (json['totalClasses'] as num).toInt(),
  presentClasses: (json['presentClasses'] as num).toInt(),
  absentClasses: (json['absentClasses'] as num).toInt(),
  excusedClasses: (json['excusedClasses'] as num).toInt(),
  attendancePercentage: (json['attendancePercentage'] as num).toDouble(),
);

Map<String, dynamic> _$$StudentAttendanceReportModelImplToJson(
  _$StudentAttendanceReportModelImpl instance,
) => <String, dynamic>{
  'studentId': instance.studentId,
  'studentName': instance.studentName,
  'registerNumber': instance.registerNumber,
  'course': instance.course,
  'department': instance.department,
  'semester': instance.semester,
  'section': instance.section,
  'academicYear': instance.academicYear,
  'totalClasses': instance.totalClasses,
  'presentClasses': instance.presentClasses,
  'absentClasses': instance.absentClasses,
  'excusedClasses': instance.excusedClasses,
  'attendancePercentage': instance.attendancePercentage,
};

_$FacultyAttendanceReportModelImpl _$$FacultyAttendanceReportModelImplFromJson(
  Map<String, dynamic> json,
) => _$FacultyAttendanceReportModelImpl(
  facultyId: (json['facultyId'] as num).toInt(),
  facultyName: json['facultyName'] as String,
  totalSessions: (json['totalSessions'] as num).toInt(),
  totalStudents: (json['totalStudents'] as num).toInt(),
  averageAttendancePercentage: (json['averageAttendancePercentage'] as num)
      .toDouble(),
  totalSubjects: (json['totalSubjects'] as num).toInt(),
);

Map<String, dynamic> _$$FacultyAttendanceReportModelImplToJson(
  _$FacultyAttendanceReportModelImpl instance,
) => <String, dynamic>{
  'facultyId': instance.facultyId,
  'facultyName': instance.facultyName,
  'totalSessions': instance.totalSessions,
  'totalStudents': instance.totalStudents,
  'averageAttendancePercentage': instance.averageAttendancePercentage,
  'totalSubjects': instance.totalSubjects,
};

_$SubjectAttendanceReportModelImpl _$$SubjectAttendanceReportModelImplFromJson(
  Map<String, dynamic> json,
) => _$SubjectAttendanceReportModelImpl(
  subjectId: (json['subjectId'] as num).toInt(),
  subjectCode: json['subjectCode'] as String,
  subjectName: json['subjectName'] as String,
  facultyName: json['facultyName'] as String,
  totalClasses: (json['totalClasses'] as num).toInt(),
  presentClasses: (json['presentClasses'] as num).toInt(),
  absentClasses: (json['absentClasses'] as num).toInt(),
  attendancePercentage: (json['attendancePercentage'] as num).toDouble(),
);

Map<String, dynamic> _$$SubjectAttendanceReportModelImplToJson(
  _$SubjectAttendanceReportModelImpl instance,
) => <String, dynamic>{
  'subjectId': instance.subjectId,
  'subjectCode': instance.subjectCode,
  'subjectName': instance.subjectName,
  'facultyName': instance.facultyName,
  'totalClasses': instance.totalClasses,
  'presentClasses': instance.presentClasses,
  'absentClasses': instance.absentClasses,
  'attendancePercentage': instance.attendancePercentage,
};

_$CourseAttendanceReportModelImpl _$$CourseAttendanceReportModelImplFromJson(
  Map<String, dynamic> json,
) => _$CourseAttendanceReportModelImpl(
  courseId: (json['courseId'] as num).toInt(),
  courseName: json['courseName'] as String,
  totalStudents: (json['totalStudents'] as num).toInt(),
  totalSessions: (json['totalSessions'] as num).toInt(),
  averageAttendancePercentage: (json['averageAttendancePercentage'] as num)
      .toDouble(),
);

Map<String, dynamic> _$$CourseAttendanceReportModelImplToJson(
  _$CourseAttendanceReportModelImpl instance,
) => <String, dynamic>{
  'courseId': instance.courseId,
  'courseName': instance.courseName,
  'totalStudents': instance.totalStudents,
  'totalSessions': instance.totalSessions,
  'averageAttendancePercentage': instance.averageAttendancePercentage,
};

_$DepartmentAttendanceReportModelImpl
_$$DepartmentAttendanceReportModelImplFromJson(Map<String, dynamic> json) =>
    _$DepartmentAttendanceReportModelImpl(
      departmentId: (json['departmentId'] as num).toInt(),
      departmentName: json['departmentName'] as String,
      totalCourses: (json['totalCourses'] as num).toInt(),
      totalStudents: (json['totalStudents'] as num).toInt(),
      totalFaculty: (json['totalFaculty'] as num).toInt(),
      averageAttendancePercentage: (json['averageAttendancePercentage'] as num)
          .toDouble(),
    );

Map<String, dynamic> _$$DepartmentAttendanceReportModelImplToJson(
  _$DepartmentAttendanceReportModelImpl instance,
) => <String, dynamic>{
  'departmentId': instance.departmentId,
  'departmentName': instance.departmentName,
  'totalCourses': instance.totalCourses,
  'totalStudents': instance.totalStudents,
  'totalFaculty': instance.totalFaculty,
  'averageAttendancePercentage': instance.averageAttendancePercentage,
};

_$AcademicYearAttendanceReportModelImpl
_$$AcademicYearAttendanceReportModelImplFromJson(Map<String, dynamic> json) =>
    _$AcademicYearAttendanceReportModelImpl(
      academicYearId: (json['academicYearId'] as num).toInt(),
      academicYearName: json['academicYearName'] as String,
      totalSessions: (json['totalSessions'] as num).toInt(),
      totalStudents: (json['totalStudents'] as num).toInt(),
      averageAttendancePercentage: (json['averageAttendancePercentage'] as num)
          .toDouble(),
    );

Map<String, dynamic> _$$AcademicYearAttendanceReportModelImplToJson(
  _$AcademicYearAttendanceReportModelImpl instance,
) => <String, dynamic>{
  'academicYearId': instance.academicYearId,
  'academicYearName': instance.academicYearName,
  'totalSessions': instance.totalSessions,
  'totalStudents': instance.totalStudents,
  'averageAttendancePercentage': instance.averageAttendancePercentage,
};

_$DateRangeAttendanceReportModelImpl
_$$DateRangeAttendanceReportModelImplFromJson(Map<String, dynamic> json) =>
    _$DateRangeAttendanceReportModelImpl(
      startDate: json['startDate'] as String,
      endDate: json['endDate'] as String,
      totalSessions: (json['totalSessions'] as num).toInt(),
      totalStudents: (json['totalStudents'] as num).toInt(),
      averageAttendancePercentage: (json['averageAttendancePercentage'] as num)
          .toDouble(),
    );

Map<String, dynamic> _$$DateRangeAttendanceReportModelImplToJson(
  _$DateRangeAttendanceReportModelImpl instance,
) => <String, dynamic>{
  'startDate': instance.startDate,
  'endDate': instance.endDate,
  'totalSessions': instance.totalSessions,
  'totalStudents': instance.totalStudents,
  'averageAttendancePercentage': instance.averageAttendancePercentage,
};

_$AttendanceSummaryModelImpl _$$AttendanceSummaryModelImplFromJson(
  Map<String, dynamic> json,
) => _$AttendanceSummaryModelImpl(
  totalStudents: (json['totalStudents'] as num).toInt(),
  presentStudents: (json['presentStudents'] as num).toInt(),
  absentStudents: (json['absentStudents'] as num).toInt(),
  excusedStudents: (json['excusedStudents'] as num).toInt(),
  attendancePercentage: (json['attendancePercentage'] as num).toDouble(),
  sessionStatus: json['sessionStatus'] as String,
);

Map<String, dynamic> _$$AttendanceSummaryModelImplToJson(
  _$AttendanceSummaryModelImpl instance,
) => <String, dynamic>{
  'totalStudents': instance.totalStudents,
  'presentStudents': instance.presentStudents,
  'absentStudents': instance.absentStudents,
  'excusedStudents': instance.excusedStudents,
  'attendancePercentage': instance.attendancePercentage,
  'sessionStatus': instance.sessionStatus,
};

_$AttendanceSessionResponseModelImpl
_$$AttendanceSessionResponseModelImplFromJson(Map<String, dynamic> json) =>
    _$AttendanceSessionResponseModelImpl(
      sessionId: (json['sessionId'] as num).toInt(),
      allocationId: (json['allocationId'] as num).toInt(),
      subjectCode: json['subjectCode'] as String,
      subjectName: json['subjectName'] as String,
      facultyName: json['facultyName'] as String,
      sessionDate: json['sessionDate'] as String,
      startTime: json['startTime'] as String,
      endTime: json['endTime'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$$AttendanceSessionResponseModelImplToJson(
  _$AttendanceSessionResponseModelImpl instance,
) => <String, dynamic>{
  'sessionId': instance.sessionId,
  'allocationId': instance.allocationId,
  'subjectCode': instance.subjectCode,
  'subjectName': instance.subjectName,
  'facultyName': instance.facultyName,
  'sessionDate': instance.sessionDate,
  'startTime': instance.startTime,
  'endTime': instance.endTime,
  'status': instance.status,
};
