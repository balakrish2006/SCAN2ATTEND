import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_department_model.freezed.dart';
part 'admin_department_model.g.dart';

@freezed
class AdminDepartmentModel with _$AdminDepartmentModel {
  const factory AdminDepartmentModel({
    required int departmentId,
    required String departmentName,
    required String departmentCode,
  }) = _AdminDepartmentModel;

  factory AdminDepartmentModel.fromJson(Map<String, dynamic> json) =>
      _$AdminDepartmentModelFromJson(json);
}
