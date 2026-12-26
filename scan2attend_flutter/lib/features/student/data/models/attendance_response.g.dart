// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AttendanceResponseModelImpl _$$AttendanceResponseModelImplFromJson(
  Map<String, dynamic> json,
) => _$AttendanceResponseModelImpl(
  attendanceId: (json['attendanceId'] as num).toInt(),
  sessionId: (json['sessionId'] as num).toInt(),
  studentId: (json['studentId'] as num).toInt(),
  studentName: json['studentName'] as String,
  registerNumber: json['registerNumber'] as String,
  courseName: json['courseName'] as String,
  sectionName: json['sectionName'] as String,
  semesterName: json['semesterName'] as String,
  academicYearLabel: json['academicYearLabel'] as String,
  facultyName: json['facultyName'] as String,
  subjectCode: json['subjectCode'] as String,
  subjectName: json['subjectName'] as String,
  attendanceTime: json['attendanceTime'] as String,
  status: json['status'] as String,
  remark: json['remark'] as String?,
);

Map<String, dynamic> _$$AttendanceResponseModelImplToJson(
  _$AttendanceResponseModelImpl instance,
) => <String, dynamic>{
  'attendanceId': instance.attendanceId,
  'sessionId': instance.sessionId,
  'studentId': instance.studentId,
  'studentName': instance.studentName,
  'registerNumber': instance.registerNumber,
  'courseName': instance.courseName,
  'sectionName': instance.sectionName,
  'semesterName': instance.semesterName,
  'academicYearLabel': instance.academicYearLabel,
  'facultyName': instance.facultyName,
  'subjectCode': instance.subjectCode,
  'subjectName': instance.subjectName,
  'attendanceTime': instance.attendanceTime,
  'status': instance.status,
  'remark': instance.remark,
};
