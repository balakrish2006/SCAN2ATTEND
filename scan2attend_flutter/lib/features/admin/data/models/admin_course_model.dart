// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_course_model.freezed.dart';
part 'admin_course_model.g.dart';

@freezed
class AdminCourseModel with _$AdminCourseModel {
  const factory AdminCourseModel({
    required int courseId,
    required String courseName,
    required String courseCode,
    required int durationSemesters,
    required int departmentId,
    required String departmentName,
  }) = _AdminCourseModel;

  factory AdminCourseModel.fromJson(Map<String, dynamic> json) => _$AdminCourseModelFromJson(json);
}
