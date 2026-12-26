// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_subject_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AdminSubjectModel _$AdminSubjectModelFromJson(Map<String, dynamic> json) {
  return _AdminSubjectModel.fromJson(json);
}

/// @nodoc
mixin _$AdminSubjectModel {
  int get subjectId => throw _privateConstructorUsedError;
  int get courseId => throw _privateConstructorUsedError;
  String get courseCode => throw _privateConstructorUsedError;
  String get subjectName => throw _privateConstructorUsedError;
  String get subjectCode => throw _privateConstructorUsedError;
  int get semesterId => throw _privateConstructorUsedError;
  int get semesterNumber => throw _privateConstructorUsedError;

  /// Serializes this AdminSubjectModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminSubjectModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminSubjectModelCopyWith<AdminSubjectModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminSubjectModelCopyWith<$Res> {
  factory $AdminSubjectModelCopyWith(
    AdminSubjectModel value,
    $Res Function(AdminSubjectModel) then,
  ) = _$AdminSubjectModelCopyWithImpl<$Res, AdminSubjectModel>;
  @useResult
  $Res call({
    int subjectId,
    int courseId,
    String courseCode,
    String subjectName,
    String subjectCode,
    int semesterId,
    int semesterNumber,
  });
}

/// @nodoc
class _$AdminSubjectModelCopyWithImpl<$Res, $Val extends AdminSubjectModel>
    implements $AdminSubjectModelCopyWith<$Res> {
  _$AdminSubjectModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminSubjectModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subjectId = null,
    Object? courseId = null,
    Object? courseCode = null,
    Object? subjectName = null,
    Object? subjectCode = null,
    Object? semesterId = null,
    Object? semesterNumber = null,
  }) {
    return _then(
      _value.copyWith(
            subjectId: null == subjectId
                ? _value.subjectId
                : subjectId // ignore: cast_nullable_to_non_nullable
                      as int,
            courseId: null == courseId
                ? _value.courseId
                : courseId // ignore: cast_nullable_to_non_nullable
                      as int,
            courseCode: null == courseCode
                ? _value.courseCode
                : courseCode // ignore: cast_nullable_to_non_nullable
                      as String,
            subjectName: null == subjectName
                ? _value.subjectName
                : subjectName // ignore: cast_nullable_to_non_nullable
                      as String,
            subjectCode: null == subjectCode
                ? _value.subjectCode
                : subjectCode // ignore: cast_nullable_to_non_nullable
                      as String,
            semesterId: null == semesterId
                ? _value.semesterId
                : semesterId // ignore: cast_nullable_to_non_nullable
                      as int,
            semesterNumber: null == semesterNumber
                ? _value.semesterNumber
                : semesterNumber // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdminSubjectModelImplCopyWith<$Res>
    implements $AdminSubjectModelCopyWith<$Res> {
  factory _$$AdminSubjectModelImplCopyWith(
    _$AdminSubjectModelImpl value,
    $Res Function(_$AdminSubjectModelImpl) then,
  ) = __$$AdminSubjectModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int subjectId,
    int courseId,
    String courseCode,
    String subjectName,
    String subjectCode,
    int semesterId,
    int semesterNumber,
  });
}

/// @nodoc
class __$$AdminSubjectModelImplCopyWithImpl<$Res>
    extends _$AdminSubjectModelCopyWithImpl<$Res, _$AdminSubjectModelImpl>
    implements _$$AdminSubjectModelImplCopyWith<$Res> {
  __$$AdminSubjectModelImplCopyWithImpl(
    _$AdminSubjectModelImpl _value,
    $Res Function(_$AdminSubjectModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminSubjectModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subjectId = null,
    Object? courseId = null,
    Object? courseCode = null,
    Object? subjectName = null,
    Object? subjectCode = null,
    Object? semesterId = null,
    Object? semesterNumber = null,
  }) {
    return _then(
      _$AdminSubjectModelImpl(
        subjectId: null == subjectId
            ? _value.subjectId
            : subjectId // ignore: cast_nullable_to_non_nullable
                  as int,
        courseId: null == courseId
            ? _value.courseId
            : courseId // ignore: cast_nullable_to_non_nullable
                  as int,
        courseCode: null == courseCode
            ? _value.courseCode
            : courseCode // ignore: cast_nullable_to_non_nullable
                  as String,
        subjectName: null == subjectName
            ? _value.subjectName
            : subjectName // ignore: cast_nullable_to_non_nullable
                  as String,
        subjectCode: null == subjectCode
            ? _value.subjectCode
            : subjectCode // ignore: cast_nullable_to_non_nullable
                  as String,
        semesterId: null == semesterId
            ? _value.semesterId
            : semesterId // ignore: cast_nullable_to_non_nullable
                  as int,
        semesterNumber: null == semesterNumber
            ? _value.semesterNumber
            : semesterNumber // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminSubjectModelImpl implements _AdminSubjectModel {
  const _$AdminSubjectModelImpl({
    required this.subjectId,
    required this.courseId,
    required this.courseCode,
    required this.subjectName,
    required this.subjectCode,
    required this.semesterId,
    required this.semesterNumber,
  });

  factory _$AdminSubjectModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminSubjectModelImplFromJson(json);

  @override
  final int subjectId;
  @override
  final int courseId;
  @override
  final String courseCode;
  @override
  final String subjectName;
  @override
  final String subjectCode;
  @override
  final int semesterId;
  @override
  final int semesterNumber;

  @override
  String toString() {
    return 'AdminSubjectModel(subjectId: $subjectId, courseId: $courseId, courseCode: $courseCode, subjectName: $subjectName, subjectCode: $subjectCode, semesterId: $semesterId, semesterNumber: $semesterNumber)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminSubjectModelImpl &&
            (identical(other.subjectId, subjectId) ||
                other.subjectId == subjectId) &&
            (identical(other.courseId, courseId) ||
                other.courseId == courseId) &&
            (identical(other.courseCode, courseCode) ||
                other.courseCode == courseCode) &&
            (identical(other.subjectName, subjectName) ||
                other.subjectName == subjectName) &&
            (identical(other.subjectCode, subjectCode) ||
                other.subjectCode == subjectCode) &&
            (identical(other.semesterId, semesterId) ||
                other.semesterId == semesterId) &&
            (identical(other.semesterNumber, semesterNumber) ||
                other.semesterNumber == semesterNumber));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    subjectId,
    courseId,
    courseCode,
    subjectName,
    subjectCode,
    semesterId,
    semesterNumber,
  );

  /// Create a copy of AdminSubjectModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminSubjectModelImplCopyWith<_$AdminSubjectModelImpl> get copyWith =>
      __$$AdminSubjectModelImplCopyWithImpl<_$AdminSubjectModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminSubjectModelImplToJson(this);
  }
}

abstract class _AdminSubjectModel implements AdminSubjectModel {
  const factory _AdminSubjectModel({
    required final int subjectId,
    required final int courseId,
    required final String courseCode,
    required final String subjectName,
    required final String subjectCode,
    required final int semesterId,
    required final int semesterNumber,
  }) = _$AdminSubjectModelImpl;

  factory _AdminSubjectModel.fromJson(Map<String, dynamic> json) =
      _$AdminSubjectModelImpl.fromJson;

  @override
  int get subjectId;
  @override
  int get courseId;
  @override
  String get courseCode;
  @override
  String get subjectName;
  @override
  String get subjectCode;
  @override
  int get semesterId;
  @override
  int get semesterNumber;

  /// Create a copy of AdminSubjectModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminSubjectModelImplCopyWith<_$AdminSubjectModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
