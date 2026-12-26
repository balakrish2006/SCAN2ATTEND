import 'package:freezed_annotation/freezed_annotation.dart';

part 'mark_attendance_request.freezed.dart';
part 'mark_attendance_request.g.dart';

@freezed
class MarkAttendanceRequestModel with _$MarkAttendanceRequestModel {
  const factory MarkAttendanceRequestModel({
    required String qrToken,
  }) = _MarkAttendanceRequestModel;

  factory MarkAttendanceRequestModel.fromJson(Map<String, dynamic> json) => _$MarkAttendanceRequestModelFromJson(json);
}
