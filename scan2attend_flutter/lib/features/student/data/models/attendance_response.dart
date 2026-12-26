import 'package:freezed_annotation/freezed_annotation.dart';

part 'attendance_response.freezed.dart';
part 'attendance_response.g.dart';

@freezed
class AttendanceResponseModel with _$AttendanceResponseModel {
  const factory AttendanceResponseModel({
    required int attendanceId,
    required int sessionId,
    required int studentId,
    required String studentName,
    required String registerNumber,
    required String courseName,
    required String sectionName,
    required String semesterName,
    required String academicYearLabel,
    required String facultyName,
    required String subjectCode,
    required String subjectName,
    required String attendanceTime,
    required String status, // PRESENT, ABSENT, EXCUSED
    String? remark,
  }) = _AttendanceResponseModel;

  factory AttendanceResponseModel.fromJson(Map<String, dynamic> json) => _$AttendanceResponseModelFromJson(json);
}
