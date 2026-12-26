import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_session_request.freezed.dart';
part 'create_session_request.g.dart';

@freezed
class CreateSessionRequestModel with _$CreateSessionRequestModel {
  const factory CreateSessionRequestModel({
    required int allocationId,
    required String sessionDate,
    required String startTime,
    required String endTime,
  }) = _CreateSessionRequestModel;

  factory CreateSessionRequestModel.fromJson(Map<String, dynamic> json) => _$CreateSessionRequestModelFromJson(json);
}
