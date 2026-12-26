import 'package:freezed_annotation/freezed_annotation.dart';
import 'attendance_response.dart';

part 'attendance_history_page_model.freezed.dart';
part 'attendance_history_page_model.g.dart';

@freezed
class AttendanceHistoryPageModel with _$AttendanceHistoryPageModel {
  const factory AttendanceHistoryPageModel({
    required List<AttendanceResponseModel> content,
    required bool last,
    required int totalPages,
    required int totalElements,
    required int size,
    required int number,
    required bool first,
    required int numberOfElements,
    required bool empty,
  }) = _AttendanceHistoryPageModel;

  factory AttendanceHistoryPageModel.fromJson(Map<String, dynamic> json) => _$AttendanceHistoryPageModelFromJson(json);
}
