// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_subject_model.freezed.dart';
part 'admin_subject_model.g.dart';

@freezed
class AdminSubjectModel with _$AdminSubjectModel {
  const factory AdminSubjectModel({
    required int subjectId,
    required int courseId,
    required String courseCode,
    required String subjectName,
    required String subjectCode,
    required int semesterId,
    required int semesterNumber,
  }) = _AdminSubjectModel;

  factory AdminSubjectModel.fromJson(Map<String, dynamic> json) => _$AdminSubjectModelFromJson(json);
}
