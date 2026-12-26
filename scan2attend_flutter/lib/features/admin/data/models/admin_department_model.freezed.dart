// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_department_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AdminDepartmentModel _$AdminDepartmentModelFromJson(Map<String, dynamic> json) {
  return _AdminDepartmentModel.fromJson(json);
}

/// @nodoc
mixin _$AdminDepartmentModel {
  int get departmentId => throw _privateConstructorUsedError;
  String get departmentName => throw _privateConstructorUsedError;
  String get departmentCode => throw _privateConstructorUsedError;

  /// Serializes this AdminDepartmentModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminDepartmentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminDepartmentModelCopyWith<AdminDepartmentModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminDepartmentModelCopyWith<$Res> {
  factory $AdminDepartmentModelCopyWith(
    AdminDepartmentModel value,
    $Res Function(AdminDepartmentModel) then,
  ) = _$AdminDepartmentModelCopyWithImpl<$Res, AdminDepartmentModel>;
  @useResult
  $Res call({int departmentId, String departmentName, String departmentCode});
}

/// @nodoc
class _$AdminDepartmentModelCopyWithImpl<
  $Res,
  $Val extends AdminDepartmentModel
>
    implements $AdminDepartmentModelCopyWith<$Res> {
  _$AdminDepartmentModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminDepartmentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? departmentId = null,
    Object? departmentName = null,
    Object? departmentCode = null,
  }) {
    return _then(
      _value.copyWith(
            departmentId: null == departmentId
                ? _value.departmentId
                : departmentId // ignore: cast_nullable_to_non_nullable
                      as int,
            departmentName: null == departmentName
                ? _value.departmentName
                : departmentName // ignore: cast_nullable_to_non_nullable
                      as String,
            departmentCode: null == departmentCode
                ? _value.departmentCode
                : departmentCode // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdminDepartmentModelImplCopyWith<$Res>
    implements $AdminDepartmentModelCopyWith<$Res> {
  factory _$$AdminDepartmentModelImplCopyWith(
    _$AdminDepartmentModelImpl value,
    $Res Function(_$AdminDepartmentModelImpl) then,
  ) = __$$AdminDepartmentModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int departmentId, String departmentName, String departmentCode});
}

/// @nodoc
class __$$AdminDepartmentModelImplCopyWithImpl<$Res>
    extends _$AdminDepartmentModelCopyWithImpl<$Res, _$AdminDepartmentModelImpl>
    implements _$$AdminDepartmentModelImplCopyWith<$Res> {
  __$$AdminDepartmentModelImplCopyWithImpl(
    _$AdminDepartmentModelImpl _value,
    $Res Function(_$AdminDepartmentModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminDepartmentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? departmentId = null,
    Object? departmentName = null,
    Object? departmentCode = null,
  }) {
    return _then(
      _$AdminDepartmentModelImpl(
        departmentId: null == departmentId
            ? _value.departmentId
            : departmentId // ignore: cast_nullable_to_non_nullable
                  as int,
        departmentName: null == departmentName
            ? _value.departmentName
            : departmentName // ignore: cast_nullable_to_non_nullable
                  as String,
        departmentCode: null == departmentCode
            ? _value.departmentCode
            : departmentCode // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminDepartmentModelImpl implements _AdminDepartmentModel {
  const _$AdminDepartmentModelImpl({
    required this.departmentId,
    required this.departmentName,
    required this.departmentCode,
  });

  factory _$AdminDepartmentModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminDepartmentModelImplFromJson(json);

  @override
  final int departmentId;
  @override
  final String departmentName;
  @override
  final String departmentCode;

  @override
  String toString() {
    return 'AdminDepartmentModel(departmentId: $departmentId, departmentName: $departmentName, departmentCode: $departmentCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminDepartmentModelImpl &&
            (identical(other.departmentId, departmentId) ||
                other.departmentId == departmentId) &&
            (identical(other.departmentName, departmentName) ||
                other.departmentName == departmentName) &&
            (identical(other.departmentCode, departmentCode) ||
                other.departmentCode == departmentCode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, departmentId, departmentName, departmentCode);

  /// Create a copy of AdminDepartmentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminDepartmentModelImplCopyWith<_$AdminDepartmentModelImpl>
  get copyWith =>
      __$$AdminDepartmentModelImplCopyWithImpl<_$AdminDepartmentModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminDepartmentModelImplToJson(this);
  }
}

abstract class _AdminDepartmentModel implements AdminDepartmentModel {
  const factory _AdminDepartmentModel({
    required final int departmentId,
    required final String departmentName,
    required final String departmentCode,
  }) = _$AdminDepartmentModelImpl;

  factory _AdminDepartmentModel.fromJson(Map<String, dynamic> json) =
      _$AdminDepartmentModelImpl.fromJson;

  @override
  int get departmentId;
  @override
  String get departmentName;
  @override
  String get departmentCode;

  /// Create a copy of AdminDepartmentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminDepartmentModelImplCopyWith<_$AdminDepartmentModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
