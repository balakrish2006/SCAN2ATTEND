// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mark_attendance_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

MarkAttendanceRequestModel _$MarkAttendanceRequestModelFromJson(
  Map<String, dynamic> json,
) {
  return _MarkAttendanceRequestModel.fromJson(json);
}

/// @nodoc
mixin _$MarkAttendanceRequestModel {
  String get qrToken => throw _privateConstructorUsedError;

  /// Serializes this MarkAttendanceRequestModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MarkAttendanceRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MarkAttendanceRequestModelCopyWith<MarkAttendanceRequestModel>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MarkAttendanceRequestModelCopyWith<$Res> {
  factory $MarkAttendanceRequestModelCopyWith(
    MarkAttendanceRequestModel value,
    $Res Function(MarkAttendanceRequestModel) then,
  ) =
      _$MarkAttendanceRequestModelCopyWithImpl<
        $Res,
        MarkAttendanceRequestModel
      >;
  @useResult
  $Res call({String qrToken});
}

/// @nodoc
class _$MarkAttendanceRequestModelCopyWithImpl<
  $Res,
  $Val extends MarkAttendanceRequestModel
>
    implements $MarkAttendanceRequestModelCopyWith<$Res> {
  _$MarkAttendanceRequestModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MarkAttendanceRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? qrToken = null}) {
    return _then(
      _value.copyWith(
            qrToken: null == qrToken
                ? _value.qrToken
                : qrToken // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MarkAttendanceRequestModelImplCopyWith<$Res>
    implements $MarkAttendanceRequestModelCopyWith<$Res> {
  factory _$$MarkAttendanceRequestModelImplCopyWith(
    _$MarkAttendanceRequestModelImpl value,
    $Res Function(_$MarkAttendanceRequestModelImpl) then,
  ) = __$$MarkAttendanceRequestModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String qrToken});
}

/// @nodoc
class __$$MarkAttendanceRequestModelImplCopyWithImpl<$Res>
    extends
        _$MarkAttendanceRequestModelCopyWithImpl<
          $Res,
          _$MarkAttendanceRequestModelImpl
        >
    implements _$$MarkAttendanceRequestModelImplCopyWith<$Res> {
  __$$MarkAttendanceRequestModelImplCopyWithImpl(
    _$MarkAttendanceRequestModelImpl _value,
    $Res Function(_$MarkAttendanceRequestModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MarkAttendanceRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? qrToken = null}) {
    return _then(
      _$MarkAttendanceRequestModelImpl(
        qrToken: null == qrToken
            ? _value.qrToken
            : qrToken // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MarkAttendanceRequestModelImpl implements _MarkAttendanceRequestModel {
  const _$MarkAttendanceRequestModelImpl({required this.qrToken});

  factory _$MarkAttendanceRequestModelImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$MarkAttendanceRequestModelImplFromJson(json);

  @override
  final String qrToken;

  @override
  String toString() {
    return 'MarkAttendanceRequestModel(qrToken: $qrToken)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MarkAttendanceRequestModelImpl &&
            (identical(other.qrToken, qrToken) || other.qrToken == qrToken));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, qrToken);

  /// Create a copy of MarkAttendanceRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MarkAttendanceRequestModelImplCopyWith<_$MarkAttendanceRequestModelImpl>
  get copyWith =>
      __$$MarkAttendanceRequestModelImplCopyWithImpl<
        _$MarkAttendanceRequestModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MarkAttendanceRequestModelImplToJson(this);
  }
}

abstract class _MarkAttendanceRequestModel
    implements MarkAttendanceRequestModel {
  const factory _MarkAttendanceRequestModel({required final String qrToken}) =
      _$MarkAttendanceRequestModelImpl;

  factory _MarkAttendanceRequestModel.fromJson(Map<String, dynamic> json) =
      _$MarkAttendanceRequestModelImpl.fromJson;

  @override
  String get qrToken;

  /// Create a copy of MarkAttendanceRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MarkAttendanceRequestModelImplCopyWith<_$MarkAttendanceRequestModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
