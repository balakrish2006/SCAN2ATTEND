// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subject_allocation_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubjectAllocationModelImpl _$$SubjectAllocationModelImplFromJson(
  Map<String, dynamic> json,
) => _$SubjectAllocationModelImpl(
  allocationId: (json['allocationId'] as num).toInt(),
  subjectId: (json['subjectId'] as num).toInt(),
  subjectCode: json['subjectCode'] as String,
  subjectName: json['subjectName'] as String,
  facultyId: (json['facultyId'] as num).toInt(),
  facultyName: json['facultyName'] as String,
  academicYearId: (json['academicYearId'] as num).toInt(),
  academicYearLabel: json['academicYearLabel'] as String,
  sectionId: (json['sectionId'] as num).toInt(),
  sectionName: json['sectionName'] as String,
);

Map<String, dynamic> _$$SubjectAllocationModelImplToJson(
  _$SubjectAllocationModelImpl instance,
) => <String, dynamic>{
  'allocationId': instance.allocationId,
  'subjectId': instance.subjectId,
  'subjectCode': instance.subjectCode,
  'subjectName': instance.subjectName,
  'facultyId': instance.facultyId,
  'facultyName': instance.facultyName,
  'academicYearId': instance.academicYearId,
  'academicYearLabel': instance.academicYearLabel,
  'sectionId': instance.sectionId,
  'sectionName': instance.sectionName,
};
