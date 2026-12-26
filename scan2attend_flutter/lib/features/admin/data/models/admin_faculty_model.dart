import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_faculty_model.freezed.dart';
part 'admin_faculty_model.g.dart';

@freezed
class AdminFacultyModel with _$AdminFacultyModel {
  const factory AdminFacultyModel({
    required int facultyId,
    required int userId,
    required String employeeId,
    required int departmentId,
    required String departmentCode,
    String? designation,
    required String email,
    required String firstName,
    required String lastName,
  }) = _AdminFacultyModel;

  factory AdminFacultyModel.fromJson(Map<String, dynamic> json) =>
      _$AdminFacultyModelFromJson(json);
}
