// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_student_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdminStudentModelImpl _$$AdminStudentModelImplFromJson(
  Map<String, dynamic> json,
) => _$AdminStudentModelImpl(
  studentId: (json['studentId'] as num).toInt(),
  userId: (json['userId'] as num).toInt(),
  registerNumber: json['registerNumber'] as String,
  courseId: (json['courseId'] as num).toInt(),
  courseCode: json['courseCode'] as String,
  email: json['email'] as String,
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
);

Map<String, dynamic> _$$AdminStudentModelImplToJson(
  _$AdminStudentModelImpl instance,
) => <String, dynamic>{
  'studentId': instance.studentId,
  'userId': instance.userId,
  'registerNumber': instance.registerNumber,
  'courseId': instance.courseId,
  'courseCode': instance.courseCode,
  'email': instance.email,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
};
