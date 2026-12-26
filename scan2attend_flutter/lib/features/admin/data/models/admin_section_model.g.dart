// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_section_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdminSectionModelImpl _$$AdminSectionModelImplFromJson(
  Map<String, dynamic> json,
) => _$AdminSectionModelImpl(
  sectionId: (json['sectionId'] as num).toInt(),
  sectionName: json['sectionName'] as String,
  courseId: (json['courseId'] as num).toInt(),
  courseCode: json['courseCode'] as String,
);

Map<String, dynamic> _$$AdminSectionModelImplToJson(
  _$AdminSectionModelImpl instance,
) => <String, dynamic>{
  'sectionId': instance.sectionId,
  'sectionName': instance.sectionName,
  'courseId': instance.courseId,
  'courseCode': instance.courseCode,
};
