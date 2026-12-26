// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_semester_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AdminSemesterModel _$AdminSemesterModelFromJson(Map<String, dynamic> json) {
  return _AdminSemesterModel.fromJson(json);
}

/// @nodoc
mixin _$AdminSemesterModel {
  int get semesterId => throw _privateConstructorUsedError;
  int get semesterNumber => throw _privateConstructorUsedError;
  String get semesterLabel => throw _privateConstructorUsedError;

  /// Serializes this AdminSemesterModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminSemesterModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminSemesterModelCopyWith<AdminSemesterModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminSemesterModelCopyWith<$Res> {
  factory $AdminSemesterModelCopyWith(
    AdminSemesterModel value,
    $Res Function(AdminSemesterModel) then,
  ) = _$AdminSemesterModelCopyWithImpl<$Res, AdminSemesterModel>;
  @useResult
  $Res call({int semesterId, int semesterNumber, String semesterLabel});
}

/// @nodoc
class _$AdminSemesterModelCopyWithImpl<$Res, $Val extends AdminSemesterModel>
    implements $AdminSemesterModelCopyWith<$Res> {
  _$AdminSemesterModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminSemesterModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? semesterId = null,
    Object? semesterNumber = null,
    Object? semesterLabel = null,
  }) {
    return _then(
      _value.copyWith(
            semesterId: null == semesterId
                ? _value.semesterId
                : semesterId // ignore: cast_nullable_to_non_nullable
                      as int,
            semesterNumber: null == semesterNumber
                ? _value.semesterNumber
                : semesterNumber // ignore: cast_nullable_to_non_nullable
                      as int,
            semesterLabel: null == semesterLabel
                ? _value.semesterLabel
                : semesterLabel // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdminSemesterModelImplCopyWith<$Res>
    implements $AdminSemesterModelCopyWith<$Res> {
  factory _$$AdminSemesterModelImplCopyWith(
    _$AdminSemesterModelImpl value,
    $Res Function(_$AdminSemesterModelImpl) then,
  ) = __$$AdminSemesterModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int semesterId, int semesterNumber, String semesterLabel});
}

/// @nodoc
class __$$AdminSemesterModelImplCopyWithImpl<$Res>
    extends _$AdminSemesterModelCopyWithImpl<$Res, _$AdminSemesterModelImpl>
    implements _$$AdminSemesterModelImplCopyWith<$Res> {
  __$$AdminSemesterModelImplCopyWithImpl(
    _$AdminSemesterModelImpl _value,
    $Res Function(_$AdminSemesterModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminSemesterModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? semesterId = null,
    Object? semesterNumber = null,
    Object? semesterLabel = null,
  }) {
    return _then(
      _$AdminSemesterModelImpl(
        semesterId: null == semesterId
            ? _value.semesterId
            : semesterId // ignore: cast_nullable_to_non_nullable
                  as int,
        semesterNumber: null == semesterNumber
            ? _value.semesterNumber
            : semesterNumber // ignore: cast_nullable_to_non_nullable
                  as int,
        semesterLabel: null == semesterLabel
            ? _value.semesterLabel
            : semesterLabel // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminSemesterModelImpl implements _AdminSemesterModel {
  const _$AdminSemesterModelImpl({
    required this.semesterId,
    required this.semesterNumber,
    required this.semesterLabel,
  });

  factory _$AdminSemesterModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminSemesterModelImplFromJson(json);

  @override
  final int semesterId;
  @override
  final int semesterNumber;
  @override
  final String semesterLabel;

  @override
  String toString() {
    return 'AdminSemesterModel(semesterId: $semesterId, semesterNumber: $semesterNumber, semesterLabel: $semesterLabel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminSemesterModelImpl &&
            (identical(other.semesterId, semesterId) ||
                other.semesterId == semesterId) &&
            (identical(other.semesterNumber, semesterNumber) ||
                other.semesterNumber == semesterNumber) &&
            (identical(other.semesterLabel, semesterLabel) ||
                other.semesterLabel == semesterLabel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, semesterId, semesterNumber, semesterLabel);

  /// Create a copy of AdminSemesterModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminSemesterModelImplCopyWith<_$AdminSemesterModelImpl> get copyWith =>
      __$$AdminSemesterModelImplCopyWithImpl<_$AdminSemesterModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminSemesterModelImplToJson(this);
  }
}

abstract class _AdminSemesterModel implements AdminSemesterModel {
  const factory _AdminSemesterModel({
    required final int semesterId,
    required final int semesterNumber,
    required final String semesterLabel,
  }) = _$AdminSemesterModelImpl;

  factory _AdminSemesterModel.fromJson(Map<String, dynamic> json) =
      _$AdminSemesterModelImpl.fromJson;

  @override
  int get semesterId;
  @override
  int get semesterNumber;
  @override
  String get semesterLabel;

  /// Create a copy of AdminSemesterModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminSemesterModelImplCopyWith<_$AdminSemesterModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
