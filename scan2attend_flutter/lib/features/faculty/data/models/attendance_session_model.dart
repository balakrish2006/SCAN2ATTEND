import 'package:freezed_annotation/freezed_annotation.dart';

part 'attendance_session_model.freezed.dart';
part 'attendance_session_model.g.dart';

@freezed
class AttendanceSessionModel with _$AttendanceSessionModel {
  const factory AttendanceSessionModel({
    required int sessionId,
    required int allocationId,
    required String subjectCode,
    required String subjectName,
    required String facultyName,
    required String sessionDate,
    required String startTime,
    required String endTime,
    required String qrToken,
    required String qrImageUrl,
    required String expiryTime,
    required String status,
  }) = _AttendanceSessionModel;

  factory AttendanceSessionModel.fromJson(Map<String, dynamic> json) => _$AttendanceSessionModelFromJson(json);
}
