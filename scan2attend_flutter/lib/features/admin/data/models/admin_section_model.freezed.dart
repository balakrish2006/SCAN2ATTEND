// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_section_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AdminSectionModel _$AdminSectionModelFromJson(Map<String, dynamic> json) {
  return _AdminSectionModel.fromJson(json);
}

/// @nodoc
mixin _$AdminSectionModel {
  int get sectionId => throw _privateConstructorUsedError;
  String get sectionName => throw _privateConstructorUsedError;
  int get courseId => throw _privateConstructorUsedError;
  String get courseCode => throw _privateConstructorUsedError;

  /// Serializes this AdminSectionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminSectionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminSectionModelCopyWith<AdminSectionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminSectionModelCopyWith<$Res> {
  factory $AdminSectionModelCopyWith(
    AdminSectionModel value,
    $Res Function(AdminSectionModel) then,
  ) = _$AdminSectionModelCopyWithImpl<$Res, AdminSectionModel>;
  @useResult
  $Res call({
    int sectionId,
    String sectionName,
    int courseId,
    String courseCode,
  });
}

/// @nodoc
class _$AdminSectionModelCopyWithImpl<$Res, $Val extends AdminSectionModel>
    implements $AdminSectionModelCopyWith<$Res> {
  _$AdminSectionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminSectionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sectionId = null,
    Object? sectionName = null,
    Object? courseId = null,
    Object? courseCode = null,
  }) {
    return _then(
      _value.copyWith(
            sectionId: null == sectionId
                ? _value.sectionId
                : sectionId // ignore: cast_nullable_to_non_nullable
                      as int,
            sectionName: null == sectionName
                ? _value.sectionName
                : sectionName // ignore: cast_nullable_to_non_nullable
                      as String,
            courseId: null == courseId
                ? _value.courseId
                : courseId // ignore: cast_nullable_to_non_nullable
                      as int,
            courseCode: null == courseCode
                ? _value.courseCode
                : courseCode // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdminSectionModelImplCopyWith<$Res>
    implements $AdminSectionModelCopyWith<$Res> {
  factory _$$AdminSectionModelImplCopyWith(
    _$AdminSectionModelImpl value,
    $Res Function(_$AdminSectionModelImpl) then,
  ) = __$$AdminSectionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int sectionId,
    String sectionName,
    int courseId,
    String courseCode,
  });
}

/// @nodoc
class __$$AdminSectionModelImplCopyWithImpl<$Res>
    extends _$AdminSectionModelCopyWithImpl<$Res, _$AdminSectionModelImpl>
    implements _$$AdminSectionModelImplCopyWith<$Res> {
  __$$AdminSectionModelImplCopyWithImpl(
    _$AdminSectionModelImpl _value,
    $Res Function(_$AdminSectionModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminSectionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sectionId = null,
    Object? sectionName = null,
    Object? courseId = null,
    Object? courseCode = null,
  }) {
    return _then(
      _$AdminSectionModelImpl(
        sectionId: null == sectionId
            ? _value.sectionId
            : sectionId // ignore: cast_nullable_to_non_nullable
                  as int,
        sectionName: null == sectionName
            ? _value.sectionName
            : sectionName // ignore: cast_nullable_to_non_nullable
                  as String,
        courseId: null == courseId
            ? _value.courseId
            : courseId // ignore: cast_nullable_to_non_nullable
                  as int,
        courseCode: null == courseCode
            ? _value.courseCode
            : courseCode // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminSectionModelImpl implements _AdminSectionModel {
  const _$AdminSectionModelImpl({
    required this.sectionId,
    required this.sectionName,
    required this.courseId,
    required this.courseCode,
  });

  factory _$AdminSectionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminSectionModelImplFromJson(json);

  @override
  final int sectionId;
  @override
  final String sectionName;
  @override
  final int courseId;
  @override
  final String courseCode;

  @override
  String toString() {
    return 'AdminSectionModel(sectionId: $sectionId, sectionName: $sectionName, courseId: $courseId, courseCode: $courseCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminSectionModelImpl &&
            (identical(other.sectionId, sectionId) ||
                other.sectionId == sectionId) &&
            (identical(other.sectionName, sectionName) ||
                other.sectionName == sectionName) &&
            (identical(other.courseId, courseId) ||
                other.courseId == courseId) &&
            (identical(other.courseCode, courseCode) ||
                other.courseCode == courseCode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, sectionId, sectionName, courseId, courseCode);

  /// Create a copy of AdminSectionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminSectionModelImplCopyWith<_$AdminSectionModelImpl> get copyWith =>
      __$$AdminSectionModelImplCopyWithImpl<_$AdminSectionModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminSectionModelImplToJson(this);
  }
}

abstract class _AdminSectionModel implements AdminSectionModel {
  const factory _AdminSectionModel({
    required final int sectionId,
    required final String sectionName,
    required final int courseId,
    required final String courseCode,
  }) = _$AdminSectionModelImpl;

  factory _AdminSectionModel.fromJson(Map<String, dynamic> json) =
      _$AdminSectionModelImpl.fromJson;

  @override
  int get sectionId;
  @override
  String get sectionName;
  @override
  int get courseId;
  @override
  String get courseCode;

  /// Create a copy of AdminSectionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminSectionModelImplCopyWith<_$AdminSectionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
