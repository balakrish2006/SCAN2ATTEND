// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_section_model.freezed.dart';
part 'admin_section_model.g.dart';

@freezed
class AdminSectionModel with _$AdminSectionModel {
  const factory AdminSectionModel({
    required int sectionId,
    required String sectionName,
    required int courseId,
    required String courseCode,
  }) = _AdminSectionModel;

  factory AdminSectionModel.fromJson(Map<String, dynamic> json) => _$AdminSectionModelFromJson(json);
}
