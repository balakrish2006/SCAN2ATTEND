import 'package:freezed_annotation/freezed_annotation.dart';

part 'subject_allocation_model.freezed.dart';
part 'subject_allocation_model.g.dart';

@freezed
class SubjectAllocationModel with _$SubjectAllocationModel {
  const factory SubjectAllocationModel({
    required int allocationId,
    required int subjectId,
    required String subjectCode,
    required String subjectName,
    required int facultyId,
    required String facultyName,
    required int academicYearId,
    required String academicYearLabel,
    required int sectionId,
    required String sectionName,
  }) = _SubjectAllocationModel;

  factory SubjectAllocationModel.fromJson(Map<String, dynamic> json) => _$SubjectAllocationModelFromJson(json);
}
