// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_student_model.freezed.dart';
part 'admin_student_model.g.dart';

@freezed
class AdminStudentModel with _$AdminStudentModel {
  const factory AdminStudentModel({
    required int studentId,
    required int userId,
    required String registerNumber,
    required int courseId,
    required String courseCode,
    required String email,
    required String firstName,
    required String lastName,
  }) = _AdminStudentModel;

  factory AdminStudentModel.fromJson(Map<String, dynamic> json) => _$AdminStudentModelFromJson(json);
}
