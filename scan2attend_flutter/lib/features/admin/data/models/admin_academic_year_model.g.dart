// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_academic_year_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdminAcademicYearModelImpl _$$AdminAcademicYearModelImplFromJson(
  Map<String, dynamic> json,
) => _$AdminAcademicYearModelImpl(
  academicYearId: (json['academicYearId'] as num).toInt(),
  startYear: (json['startYear'] as num).toInt(),
  endYear: (json['endYear'] as num).toInt(),
  label: json['label'] as String,
  isCurrent: json['isCurrent'] as bool,
);

Map<String, dynamic> _$$AdminAcademicYearModelImplToJson(
  _$AdminAcademicYearModelImpl instance,
) => <String, dynamic>{
  'academicYearId': instance.academicYearId,
  'startYear': instance.startYear,
  'endYear': instance.endYear,
  'label': instance.label,
  'isCurrent': instance.isCurrent,
};
