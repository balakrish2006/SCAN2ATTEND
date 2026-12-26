// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_academic_year_model.freezed.dart';
part 'admin_academic_year_model.g.dart';

@freezed
class AdminAcademicYearModel with _$AdminAcademicYearModel {
  const factory AdminAcademicYearModel({
    required int academicYearId,
    required int startYear,
    required int endYear,
    required String label,
    required bool isCurrent,
  }) = _AdminAcademicYearModel;

  factory AdminAcademicYearModel.fromJson(Map<String, dynamic> json) =>
      _$AdminAcademicYearModelFromJson(json);
}
