// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_faculty_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdminFacultyModelImpl _$$AdminFacultyModelImplFromJson(
  Map<String, dynamic> json,
) => _$AdminFacultyModelImpl(
  facultyId: (json['facultyId'] as num).toInt(),
  userId: (json['userId'] as num).toInt(),
  employeeId: json['employeeId'] as String,
  departmentId: (json['departmentId'] as num).toInt(),
  departmentCode: json['departmentCode'] as String,
  designation: json['designation'] as String?,
  email: json['email'] as String,
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
);

Map<String, dynamic> _$$AdminFacultyModelImplToJson(
  _$AdminFacultyModelImpl instance,
) => <String, dynamic>{
  'facultyId': instance.facultyId,
  'userId': instance.userId,
  'employeeId': instance.employeeId,
  'departmentId': instance.departmentId,
  'departmentCode': instance.departmentCode,
  'designation': instance.designation,
  'email': instance.email,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
};
