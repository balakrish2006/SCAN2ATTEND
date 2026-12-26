// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_semester_model.freezed.dart';
part 'admin_semester_model.g.dart';

@freezed
class AdminSemesterModel with _$AdminSemesterModel {
  const factory AdminSemesterModel({
    required int semesterId,
    required int semesterNumber,
    required String semesterLabel,
  }) = _AdminSemesterModel;

  factory AdminSemesterModel.fromJson(Map<String, dynamic> json) => _$AdminSemesterModelFromJson(json);
}
