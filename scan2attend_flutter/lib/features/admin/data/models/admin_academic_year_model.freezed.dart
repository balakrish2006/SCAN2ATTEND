// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_academic_year_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AdminAcademicYearModel _$AdminAcademicYearModelFromJson(
  Map<String, dynamic> json,
) {
  return _AdminAcademicYearModel.fromJson(json);
}

/// @nodoc
mixin _$AdminAcademicYearModel {
  int get academicYearId => throw _privateConstructorUsedError;
  int get startYear => throw _privateConstructorUsedError;
  int get endYear => throw _privateConstructorUsedError;
  String get label => throw _privateConstructorUsedError;
  bool get isCurrent => throw _privateConstructorUsedError;

  /// Serializes this AdminAcademicYearModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminAcademicYearModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminAcademicYearModelCopyWith<AdminAcademicYearModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminAcademicYearModelCopyWith<$Res> {
  factory $AdminAcademicYearModelCopyWith(
    AdminAcademicYearModel value,
    $Res Function(AdminAcademicYearModel) then,
  ) = _$AdminAcademicYearModelCopyWithImpl<$Res, AdminAcademicYearModel>;
  @useResult
  $Res call({
    int academicYearId,
    int startYear,
    int endYear,
    String label,
    bool isCurrent,
  });
}

/// @nodoc
class _$AdminAcademicYearModelCopyWithImpl<
  $Res,
  $Val extends AdminAcademicYearModel
>
    implements $AdminAcademicYearModelCopyWith<$Res> {
  _$AdminAcademicYearModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminAcademicYearModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? academicYearId = null,
    Object? startYear = null,
    Object? endYear = null,
    Object? label = null,
    Object? isCurrent = null,
  }) {
    return _then(
      _value.copyWith(
            academicYearId: null == academicYearId
                ? _value.academicYearId
                : academicYearId // ignore: cast_nullable_to_non_nullable
                      as int,
            startYear: null == startYear
                ? _value.startYear
                : startYear // ignore: cast_nullable_to_non_nullable
                      as int,
            endYear: null == endYear
                ? _value.endYear
                : endYear // ignore: cast_nullable_to_non_nullable
                      as int,
            label: null == label
                ? _value.label
                : label // ignore: cast_nullable_to_non_nullable
                      as String,
            isCurrent: null == isCurrent
                ? _value.isCurrent
                : isCurrent // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdminAcademicYearModelImplCopyWith<$Res>
    implements $AdminAcademicYearModelCopyWith<$Res> {
  factory _$$AdminAcademicYearModelImplCopyWith(
    _$AdminAcademicYearModelImpl value,
    $Res Function(_$AdminAcademicYearModelImpl) then,
  ) = __$$AdminAcademicYearModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int academicYearId,
    int startYear,
    int endYear,
    String label,
    bool isCurrent,
  });
}

/// @nodoc
class __$$AdminAcademicYearModelImplCopyWithImpl<$Res>
    extends
        _$AdminAcademicYearModelCopyWithImpl<$Res, _$AdminAcademicYearModelImpl>
    implements _$$AdminAcademicYearModelImplCopyWith<$Res> {
  __$$AdminAcademicYearModelImplCopyWithImpl(
    _$AdminAcademicYearModelImpl _value,
    $Res Function(_$AdminAcademicYearModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminAcademicYearModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? academicYearId = null,
    Object? startYear = null,
    Object? endYear = null,
    Object? label = null,
    Object? isCurrent = null,
  }) {
    return _then(
      _$AdminAcademicYearModelImpl(
        academicYearId: null == academicYearId
            ? _value.academicYearId
            : academicYearId // ignore: cast_nullable_to_non_nullable
                  as int,
        startYear: null == startYear
            ? _value.startYear
            : startYear // ignore: cast_nullable_to_non_nullable
                  as int,
        endYear: null == endYear
            ? _value.endYear
            : endYear // ignore: cast_nullable_to_non_nullable
                  as int,
        label: null == label
            ? _value.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String,
        isCurrent: null == isCurrent
            ? _value.isCurrent
            : isCurrent // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminAcademicYearModelImpl implements _AdminAcademicYearModel {
  const _$AdminAcademicYearModelImpl({
    required this.academicYearId,
    required this.startYear,
    required this.endYear,
    required this.label,
    required this.isCurrent,
  });

  factory _$AdminAcademicYearModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminAcademicYearModelImplFromJson(json);

  @override
  final int academicYearId;
  @override
  final int startYear;
  @override
  final int endYear;
  @override
  final String label;
  @override
  final bool isCurrent;

  @override
  String toString() {
    return 'AdminAcademicYearModel(academicYearId: $academicYearId, startYear: $startYear, endYear: $endYear, label: $label, isCurrent: $isCurrent)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminAcademicYearModelImpl &&
            (identical(other.academicYearId, academicYearId) ||
                other.academicYearId == academicYearId) &&
            (identical(other.startYear, startYear) ||
                other.startYear == startYear) &&
            (identical(other.endYear, endYear) || other.endYear == endYear) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.isCurrent, isCurrent) ||
                other.isCurrent == isCurrent));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    academicYearId,
    startYear,
    endYear,
    label,
    isCurrent,
  );

  /// Create a copy of AdminAcademicYearModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminAcademicYearModelImplCopyWith<_$AdminAcademicYearModelImpl>
  get copyWith =>
      __$$AdminAcademicYearModelImplCopyWithImpl<_$AdminAcademicYearModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminAcademicYearModelImplToJson(this);
  }
}

abstract class _AdminAcademicYearModel implements AdminAcademicYearModel {
  const factory _AdminAcademicYearModel({
    required final int academicYearId,
    required final int startYear,
    required final int endYear,
    required final String label,
    required final bool isCurrent,
  }) = _$AdminAcademicYearModelImpl;

  factory _AdminAcademicYearModel.fromJson(Map<String, dynamic> json) =
      _$AdminAcademicYearModelImpl.fromJson;

  @override
  int get academicYearId;
  @override
  int get startYear;
  @override
  int get endYear;
  @override
  String get label;
  @override
  bool get isCurrent;

  /// Create a copy of AdminAcademicYearModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminAcademicYearModelImplCopyWith<_$AdminAcademicYearModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
