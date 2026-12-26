// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_session_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AttendanceSessionModel _$AttendanceSessionModelFromJson(
  Map<String, dynamic> json,
) {
  return _AttendanceSessionModel.fromJson(json);
}

/// @nodoc
mixin _$AttendanceSessionModel {
  int get sessionId => throw _privateConstructorUsedError;
  int get allocationId => throw _privateConstructorUsedError;
  String get subjectCode => throw _privateConstructorUsedError;
  String get subjectName => throw _privateConstructorUsedError;
  String get facultyName => throw _privateConstructorUsedError;
  String get sessionDate => throw _privateConstructorUsedError;
  String get startTime => throw _privateConstructorUsedError;
  String get endTime => throw _privateConstructorUsedError;
  String get qrToken => throw _privateConstructorUsedError;
  String get qrImageUrl => throw _privateConstructorUsedError;
  String get expiryTime => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;

  /// Serializes this AttendanceSessionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AttendanceSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AttendanceSessionModelCopyWith<AttendanceSessionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AttendanceSessionModelCopyWith<$Res> {
  factory $AttendanceSessionModelCopyWith(
    AttendanceSessionModel value,
    $Res Function(AttendanceSessionModel) then,
  ) = _$AttendanceSessionModelCopyWithImpl<$Res, AttendanceSessionModel>;
  @useResult
  $Res call({
    int sessionId,
    int allocationId,
    String subjectCode,
    String subjectName,
    String facultyName,
    String sessionDate,
    String startTime,
    String endTime,
    String qrToken,
    String qrImageUrl,
    String expiryTime,
    String status,
  });
}

/// @nodoc
class _$AttendanceSessionModelCopyWithImpl<
  $Res,
  $Val extends AttendanceSessionModel
>
    implements $AttendanceSessionModelCopyWith<$Res> {
  _$AttendanceSessionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AttendanceSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? allocationId = null,
    Object? subjectCode = null,
    Object? subjectName = null,
    Object? facultyName = null,
    Object? sessionDate = null,
    Object? startTime = null,
    Object? endTime = null,
    Object? qrToken = null,
    Object? qrImageUrl = null,
    Object? expiryTime = null,
    Object? status = null,
  }) {
    return _then(
      _value.copyWith(
            sessionId: null == sessionId
                ? _value.sessionId
                : sessionId // ignore: cast_nullable_to_non_nullable
                      as int,
            allocationId: null == allocationId
                ? _value.allocationId
                : allocationId // ignore: cast_nullable_to_non_nullable
                      as int,
            subjectCode: null == subjectCode
                ? _value.subjectCode
                : subjectCode // ignore: cast_nullable_to_non_nullable
                      as String,
            subjectName: null == subjectName
                ? _value.subjectName
                : subjectName // ignore: cast_nullable_to_non_nullable
                      as String,
            facultyName: null == facultyName
                ? _value.facultyName
                : facultyName // ignore: cast_nullable_to_non_nullable
                      as String,
            sessionDate: null == sessionDate
                ? _value.sessionDate
                : sessionDate // ignore: cast_nullable_to_non_nullable
                      as String,
            startTime: null == startTime
                ? _value.startTime
                : startTime // ignore: cast_nullable_to_non_nullable
                      as String,
            endTime: null == endTime
                ? _value.endTime
                : endTime // ignore: cast_nullable_to_non_nullable
                      as String,
            qrToken: null == qrToken
                ? _value.qrToken
                : qrToken // ignore: cast_nullable_to_non_nullable
                      as String,
            qrImageUrl: null == qrImageUrl
                ? _value.qrImageUrl
                : qrImageUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            expiryTime: null == expiryTime
                ? _value.expiryTime
                : expiryTime // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AttendanceSessionModelImplCopyWith<$Res>
    implements $AttendanceSessionModelCopyWith<$Res> {
  factory _$$AttendanceSessionModelImplCopyWith(
    _$AttendanceSessionModelImpl value,
    $Res Function(_$AttendanceSessionModelImpl) then,
  ) = __$$AttendanceSessionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int sessionId,
    int allocationId,
    String subjectCode,
    String subjectName,
    String facultyName,
    String sessionDate,
    String startTime,
    String endTime,
    String qrToken,
    String qrImageUrl,
    String expiryTime,
    String status,
  });
}

/// @nodoc
class __$$AttendanceSessionModelImplCopyWithImpl<$Res>
    extends
        _$AttendanceSessionModelCopyWithImpl<$Res, _$AttendanceSessionModelImpl>
    implements _$$AttendanceSessionModelImplCopyWith<$Res> {
  __$$AttendanceSessionModelImplCopyWithImpl(
    _$AttendanceSessionModelImpl _value,
    $Res Function(_$AttendanceSessionModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AttendanceSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? allocationId = null,
    Object? subjectCode = null,
    Object? subjectName = null,
    Object? facultyName = null,
    Object? sessionDate = null,
    Object? startTime = null,
    Object? endTime = null,
    Object? qrToken = null,
    Object? qrImageUrl = null,
    Object? expiryTime = null,
    Object? status = null,
  }) {
    return _then(
      _$AttendanceSessionModelImpl(
        sessionId: null == sessionId
            ? _value.sessionId
            : sessionId // ignore: cast_nullable_to_non_nullable
                  as int,
        allocationId: null == allocationId
            ? _value.allocationId
            : allocationId // ignore: cast_nullable_to_non_nullable
                  as int,
        subjectCode: null == subjectCode
            ? _value.subjectCode
            : subjectCode // ignore: cast_nullable_to_non_nullable
                  as String,
        subjectName: null == subjectName
            ? _value.subjectName
            : subjectName // ignore: cast_nullable_to_non_nullable
                  as String,
        facultyName: null == facultyName
            ? _value.facultyName
            : facultyName // ignore: cast_nullable_to_non_nullable
                  as String,
        sessionDate: null == sessionDate
            ? _value.sessionDate
            : sessionDate // ignore: cast_nullable_to_non_nullable
                  as String,
        startTime: null == startTime
            ? _value.startTime
            : startTime // ignore: cast_nullable_to_non_nullable
                  as String,
        endTime: null == endTime
            ? _value.endTime
            : endTime // ignore: cast_nullable_to_non_nullable
                  as String,
        qrToken: null == qrToken
            ? _value.qrToken
            : qrToken // ignore: cast_nullable_to_non_nullable
                  as String,
        qrImageUrl: null == qrImageUrl
            ? _value.qrImageUrl
            : qrImageUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        expiryTime: null == expiryTime
            ? _value.expiryTime
            : expiryTime // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AttendanceSessionModelImpl implements _AttendanceSessionModel {
  const _$AttendanceSessionModelImpl({
    required this.sessionId,
    required this.allocationId,
    required this.subjectCode,
    required this.subjectName,
    required this.facultyName,
    required this.sessionDate,
    required this.startTime,
    required this.endTime,
    required this.qrToken,
    required this.qrImageUrl,
    required this.expiryTime,
    required this.status,
  });

  factory _$AttendanceSessionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AttendanceSessionModelImplFromJson(json);

  @override
  final int sessionId;
  @override
  final int allocationId;
  @override
  final String subjectCode;
  @override
  final String subjectName;
  @override
  final String facultyName;
  @override
  final String sessionDate;
  @override
  final String startTime;
  @override
  final String endTime;
  @override
  final String qrToken;
  @override
  final String qrImageUrl;
  @override
  final String expiryTime;
  @override
  final String status;

  @override
  String toString() {
    return 'AttendanceSessionModel(sessionId: $sessionId, allocationId: $allocationId, subjectCode: $subjectCode, subjectName: $subjectName, facultyName: $facultyName, sessionDate: $sessionDate, startTime: $startTime, endTime: $endTime, qrToken: $qrToken, qrImageUrl: $qrImageUrl, expiryTime: $expiryTime, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AttendanceSessionModelImpl &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            (identical(other.allocationId, allocationId) ||
                other.allocationId == allocationId) &&
            (identical(other.subjectCode, subjectCode) ||
                other.subjectCode == subjectCode) &&
            (identical(other.subjectName, subjectName) ||
                other.subjectName == subjectName) &&
            (identical(other.facultyName, facultyName) ||
                other.facultyName == facultyName) &&
            (identical(other.sessionDate, sessionDate) ||
                other.sessionDate == sessionDate) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.qrToken, qrToken) || other.qrToken == qrToken) &&
            (identical(other.qrImageUrl, qrImageUrl) ||
                other.qrImageUrl == qrImageUrl) &&
            (identical(other.expiryTime, expiryTime) ||
                other.expiryTime == expiryTime) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    sessionId,
    allocationId,
    subjectCode,
    subjectName,
    facultyName,
    sessionDate,
    startTime,
    endTime,
    qrToken,
    qrImageUrl,
    expiryTime,
    status,
  );

  /// Create a copy of AttendanceSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AttendanceSessionModelImplCopyWith<_$AttendanceSessionModelImpl>
  get copyWith =>
      __$$AttendanceSessionModelImplCopyWithImpl<_$AttendanceSessionModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AttendanceSessionModelImplToJson(this);
  }
}

abstract class _AttendanceSessionModel implements AttendanceSessionModel {
  const factory _AttendanceSessionModel({
    required final int sessionId,
    required final int allocationId,
    required final String subjectCode,
    required final String subjectName,
    required final String facultyName,
    required final String sessionDate,
    required final String startTime,
    required final String endTime,
    required final String qrToken,
    required final String qrImageUrl,
    required final String expiryTime,
    required final String status,
  }) = _$AttendanceSessionModelImpl;

  factory _AttendanceSessionModel.fromJson(Map<String, dynamic> json) =
      _$AttendanceSessionModelImpl.fromJson;

  @override
  int get sessionId;
  @override
  int get allocationId;
  @override
  String get subjectCode;
  @override
  String get subjectName;
  @override
  String get facultyName;
  @override
  String get sessionDate;
  @override
  String get startTime;
  @override
  String get endTime;
  @override
  String get qrToken;
  @override
  String get qrImageUrl;
  @override
  String get expiryTime;
  @override
  String get status;

  /// Create a copy of AttendanceSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AttendanceSessionModelImplCopyWith<_$AttendanceSessionModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
