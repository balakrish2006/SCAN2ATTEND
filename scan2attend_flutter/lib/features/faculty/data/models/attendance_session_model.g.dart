// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_session_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AttendanceSessionModelImpl _$$AttendanceSessionModelImplFromJson(
  Map<String, dynamic> json,
) => _$AttendanceSessionModelImpl(
  sessionId: (json['sessionId'] as num).toInt(),
  allocationId: (json['allocationId'] as num).toInt(),
  subjectCode: json['subjectCode'] as String,
  subjectName: json['subjectName'] as String,
  facultyName: json['facultyName'] as String,
  sessionDate: json['sessionDate'] as String,
  startTime: json['startTime'] as String,
  endTime: json['endTime'] as String,
  qrToken: json['qrToken'] as String,
  qrImageUrl: json['qrImageUrl'] as String,
  expiryTime: json['expiryTime'] as String,
  status: json['status'] as String,
);

Map<String, dynamic> _$$AttendanceSessionModelImplToJson(
  _$AttendanceSessionModelImpl instance,
) => <String, dynamic>{
  'sessionId': instance.sessionId,
  'allocationId': instance.allocationId,
  'subjectCode': instance.subjectCode,
  'subjectName': instance.subjectName,
  'facultyName': instance.facultyName,
  'sessionDate': instance.sessionDate,
  'startTime': instance.startTime,
  'endTime': instance.endTime,
  'qrToken': instance.qrToken,
  'qrImageUrl': instance.qrImageUrl,
  'expiryTime': instance.expiryTime,
  'status': instance.status,
};
