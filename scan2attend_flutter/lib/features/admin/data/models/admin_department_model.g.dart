// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_department_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdminDepartmentModelImpl _$$AdminDepartmentModelImplFromJson(
  Map<String, dynamic> json,
) => _$AdminDepartmentModelImpl(
  departmentId: (json['departmentId'] as num).toInt(),
  departmentName: json['departmentName'] as String,
  departmentCode: json['departmentCode'] as String,
);

Map<String, dynamic> _$$AdminDepartmentModelImplToJson(
  _$AdminDepartmentModelImpl instance,
) => <String, dynamic>{
  'departmentId': instance.departmentId,
  'departmentName': instance.departmentName,
  'departmentCode': instance.departmentCode,
};
