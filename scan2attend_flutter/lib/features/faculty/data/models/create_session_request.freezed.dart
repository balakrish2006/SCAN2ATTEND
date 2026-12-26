// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_session_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CreateSessionRequestModel _$CreateSessionRequestModelFromJson(
  Map<String, dynamic> json,
) {
  return _CreateSessionRequestModel.fromJson(json);
}

/// @nodoc
mixin _$CreateSessionRequestModel {
  int get allocationId => throw _privateConstructorUsedError;
  String get sessionDate => throw _privateConstructorUsedError;
  String get startTime => throw _privateConstructorUsedError;
  String get endTime => throw _privateConstructorUsedError;

  /// Serializes this CreateSessionRequestModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreateSessionRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreateSessionRequestModelCopyWith<CreateSessionRequestModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateSessionRequestModelCopyWith<$Res> {
  factory $CreateSessionRequestModelCopyWith(
    CreateSessionRequestModel value,
    $Res Function(CreateSessionRequestModel) then,
  ) = _$CreateSessionRequestModelCopyWithImpl<$Res, CreateSessionRequestModel>;
  @useResult
  $Res call({
    int allocationId,
    String sessionDate,
    String startTime,
    String endTime,
  });
}

/// @nodoc
class _$CreateSessionRequestModelCopyWithImpl<
  $Res,
  $Val extends CreateSessionRequestModel
>
    implements $CreateSessionRequestModelCopyWith<$Res> {
  _$CreateSessionRequestModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateSessionRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? allocationId = null,
    Object? sessionDate = null,
    Object? startTime = null,
    Object? endTime = null,
  }) {
    return _then(
      _value.copyWith(
            allocationId: null == allocationId
                ? _value.allocationId
                : allocationId // ignore: cast_nullable_to_non_nullable
                      as int,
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CreateSessionRequestModelImplCopyWith<$Res>
    implements $CreateSessionRequestModelCopyWith<$Res> {
  factory _$$CreateSessionRequestModelImplCopyWith(
    _$CreateSessionRequestModelImpl value,
    $Res Function(_$CreateSessionRequestModelImpl) then,
  ) = __$$CreateSessionRequestModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int allocationId,
    String sessionDate,
    String startTime,
    String endTime,
  });
}

/// @nodoc
class __$$CreateSessionRequestModelImplCopyWithImpl<$Res>
    extends
        _$CreateSessionRequestModelCopyWithImpl<
          $Res,
          _$CreateSessionRequestModelImpl
        >
    implements _$$CreateSessionRequestModelImplCopyWith<$Res> {
  __$$CreateSessionRequestModelImplCopyWithImpl(
    _$CreateSessionRequestModelImpl _value,
    $Res Function(_$CreateSessionRequestModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CreateSessionRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? allocationId = null,
    Object? sessionDate = null,
    Object? startTime = null,
    Object? endTime = null,
  }) {
    return _then(
      _$CreateSessionRequestModelImpl(
        allocationId: null == allocationId
            ? _value.allocationId
            : allocationId // ignore: cast_nullable_to_non_nullable
                  as int,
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateSessionRequestModelImpl implements _CreateSessionRequestModel {
  const _$CreateSessionRequestModelImpl({
    required this.allocationId,
    required this.sessionDate,
    required this.startTime,
    required this.endTime,
  });

  factory _$CreateSessionRequestModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateSessionRequestModelImplFromJson(json);

  @override
  final int allocationId;
  @override
  final String sessionDate;
  @override
  final String startTime;
  @override
  final String endTime;

  @override
  String toString() {
    return 'CreateSessionRequestModel(allocationId: $allocationId, sessionDate: $sessionDate, startTime: $startTime, endTime: $endTime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateSessionRequestModelImpl &&
            (identical(other.allocationId, allocationId) ||
                other.allocationId == allocationId) &&
            (identical(other.sessionDate, sessionDate) ||
                other.sessionDate == sessionDate) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, allocationId, sessionDate, startTime, endTime);

  /// Create a copy of CreateSessionRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateSessionRequestModelImplCopyWith<_$CreateSessionRequestModelImpl>
  get copyWith =>
      __$$CreateSessionRequestModelImplCopyWithImpl<
        _$CreateSessionRequestModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateSessionRequestModelImplToJson(this);
  }
}

abstract class _CreateSessionRequestModel implements CreateSessionRequestModel {
  const factory _CreateSessionRequestModel({
    required final int allocationId,
    required final String sessionDate,
    required final String startTime,
    required final String endTime,
  }) = _$CreateSessionRequestModelImpl;

  factory _CreateSessionRequestModel.fromJson(Map<String, dynamic> json) =
      _$CreateSessionRequestModelImpl.fromJson;

  @override
  int get allocationId;
  @override
  String get sessionDate;
  @override
  String get startTime;
  @override
  String get endTime;

  /// Create a copy of CreateSessionRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateSessionRequestModelImplCopyWith<_$CreateSessionRequestModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
