// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_subject_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdminSubjectModelImpl _$$AdminSubjectModelImplFromJson(
  Map<String, dynamic> json,
) => _$AdminSubjectModelImpl(
  subjectId: (json['subjectId'] as num).toInt(),
  courseId: (json['courseId'] as num).toInt(),
  courseCode: json['courseCode'] as String,
  subjectName: json['subjectName'] as String,
  subjectCode: json['subjectCode'] as String,
  semesterId: (json['semesterId'] as num).toInt(),
  semesterNumber: (json['semesterNumber'] as num).toInt(),
);

Map<String, dynamic> _$$AdminSubjectModelImplToJson(
  _$AdminSubjectModelImpl instance,
) => <String, dynamic>{
  'subjectId': instance.subjectId,
  'courseId': instance.courseId,
  'courseCode': instance.courseCode,
  'subjectName': instance.subjectName,
  'subjectCode': instance.subjectCode,
  'semesterId': instance.semesterId,
  'semesterNumber': instance.semesterNumber,
};
