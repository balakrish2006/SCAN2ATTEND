import 'package:freezed_annotation/freezed_annotation.dart';

part 'student_response.freezed.dart';
part 'student_response.g.dart';

@freezed
class StudentResponseModel with _$StudentResponseModel {
  const factory StudentResponseModel({
    required int studentId,
    required int userId,
    required String registerNumber,
    required int courseId,
    required String courseCode,
    required String email,
    required String firstName,
    required String lastName,
  }) = _StudentResponseModel;

  factory StudentResponseModel.fromJson(Map<String, dynamic> json) => _$StudentResponseModelFromJson(json);
}
