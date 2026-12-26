// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_course_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdminCourseModelImpl _$$AdminCourseModelImplFromJson(
  Map<String, dynamic> json,
) => _$AdminCourseModelImpl(
  courseId: (json['courseId'] as num).toInt(),
  courseName: json['courseName'] as String,
  courseCode: json['courseCode'] as String,
  durationSemesters: (json['durationSemesters'] as num).toInt(),
  departmentId: (json['departmentId'] as num).toInt(),
  departmentName: json['departmentName'] as String,
);

Map<String, dynamic> _$$AdminCourseModelImplToJson(
  _$AdminCourseModelImpl instance,
) => <String, dynamic>{
  'courseId': instance.courseId,
  'courseName': instance.courseName,
  'courseCode': instance.courseCode,
  'durationSemesters': instance.durationSemesters,
  'departmentId': instance.departmentId,
  'departmentName': instance.departmentName,
};
