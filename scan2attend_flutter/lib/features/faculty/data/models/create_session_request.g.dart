// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_session_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CreateSessionRequestModelImpl _$$CreateSessionRequestModelImplFromJson(
  Map<String, dynamic> json,
) => _$CreateSessionRequestModelImpl(
  allocationId: (json['allocationId'] as num).toInt(),
  sessionDate: json['sessionDate'] as String,
  startTime: json['startTime'] as String,
  endTime: json['endTime'] as String,
);

Map<String, dynamic> _$$CreateSessionRequestModelImplToJson(
  _$CreateSessionRequestModelImpl instance,
) => <String, dynamic>{
  'allocationId': instance.allocationId,
  'sessionDate': instance.sessionDate,
  'startTime': instance.startTime,
  'endTime': instance.endTime,
};
