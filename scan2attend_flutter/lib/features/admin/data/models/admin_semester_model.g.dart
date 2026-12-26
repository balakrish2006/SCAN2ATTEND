// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_semester_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdminSemesterModelImpl _$$AdminSemesterModelImplFromJson(
  Map<String, dynamic> json,
) => _$AdminSemesterModelImpl(
  semesterId: (json['semesterId'] as num).toInt(),
  semesterNumber: (json['semesterNumber'] as num).toInt(),
  semesterLabel: json['semesterLabel'] as String,
);

Map<String, dynamic> _$$AdminSemesterModelImplToJson(
  _$AdminSemesterModelImpl instance,
) => <String, dynamic>{
  'semesterId': instance.semesterId,
  'semesterNumber': instance.semesterNumber,
  'semesterLabel': instance.semesterLabel,
};
