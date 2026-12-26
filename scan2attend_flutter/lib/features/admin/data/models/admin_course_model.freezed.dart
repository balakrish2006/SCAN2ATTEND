// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_course_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AdminCourseModel _$AdminCourseModelFromJson(Map<String, dynamic> json) {
  return _AdminCourseModel.fromJson(json);
}

/// @nodoc
mixin _$AdminCourseModel {
  int get courseId => throw _privateConstructorUsedError;
  String get courseName => throw _privateConstructorUsedError;
  String get courseCode => throw _privateConstructorUsedError;
  int get durationSemesters => throw _privateConstructorUsedError;
  int get departmentId => throw _privateConstructorUsedError;
  String get departmentName => throw _privateConstructorUsedError;

  /// Serializes this AdminCourseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminCourseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminCourseModelCopyWith<AdminCourseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminCourseModelCopyWith<$Res> {
  factory $AdminCourseModelCopyWith(
    AdminCourseModel value,
    $Res Function(AdminCourseModel) then,
  ) = _$AdminCourseModelCopyWithImpl<$Res, AdminCourseModel>;
  @useResult
  $Res call({
    int courseId,
    String courseName,
    String courseCode,
    int durationSemesters,
    int departmentId,
    String departmentName,
  });
}

/// @nodoc
class _$AdminCourseModelCopyWithImpl<$Res, $Val extends AdminCourseModel>
    implements $AdminCourseModelCopyWith<$Res> {
  _$AdminCourseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminCourseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? courseId = null,
    Object? courseName = null,
    Object? courseCode = null,
    Object? durationSemesters = null,
    Object? departmentId = null,
    Object? departmentName = null,
  }) {
    return _then(
      _value.copyWith(
            courseId: null == courseId
                ? _value.courseId
                : courseId // ignore: cast_nullable_to_non_nullable
                      as int,
            courseName: null == courseName
                ? _value.courseName
                : courseName // ignore: cast_nullable_to_non_nullable
                      as String,
            courseCode: null == courseCode
                ? _value.courseCode
                : courseCode // ignore: cast_nullable_to_non_nullable
                      as String,
            durationSemesters: null == durationSemesters
                ? _value.durationSemesters
                : durationSemesters // ignore: cast_nullable_to_non_nullable
                      as int,
            departmentId: null == departmentId
                ? _value.departmentId
                : departmentId // ignore: cast_nullable_to_non_nullable
                      as int,
            departmentName: null == departmentName
                ? _value.departmentName
                : departmentName // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdminCourseModelImplCopyWith<$Res>
    implements $AdminCourseModelCopyWith<$Res> {
  factory _$$AdminCourseModelImplCopyWith(
    _$AdminCourseModelImpl value,
    $Res Function(_$AdminCourseModelImpl) then,
  ) = __$$AdminCourseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int courseId,
    String courseName,
    String courseCode,
    int durationSemesters,
    int departmentId,
    String departmentName,
  });
}

/// @nodoc
class __$$AdminCourseModelImplCopyWithImpl<$Res>
    extends _$AdminCourseModelCopyWithImpl<$Res, _$AdminCourseModelImpl>
    implements _$$AdminCourseModelImplCopyWith<$Res> {
  __$$AdminCourseModelImplCopyWithImpl(
    _$AdminCourseModelImpl _value,
    $Res Function(_$AdminCourseModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminCourseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? courseId = null,
    Object? courseName = null,
    Object? courseCode = null,
    Object? durationSemesters = null,
    Object? departmentId = null,
    Object? departmentName = null,
  }) {
    return _then(
      _$AdminCourseModelImpl(
        courseId: null == courseId
            ? _value.courseId
            : courseId // ignore: cast_nullable_to_non_nullable
                  as int,
        courseName: null == courseName
            ? _value.courseName
            : courseName // ignore: cast_nullable_to_non_nullable
                  as String,
        courseCode: null == courseCode
            ? _value.courseCode
            : courseCode // ignore: cast_nullable_to_non_nullable
                  as String,
        durationSemesters: null == durationSemesters
            ? _value.durationSemesters
            : durationSemesters // ignore: cast_nullable_to_non_nullable
                  as int,
        departmentId: null == departmentId
            ? _value.departmentId
            : departmentId // ignore: cast_nullable_to_non_nullable
                  as int,
        departmentName: null == departmentName
            ? _value.departmentName
            : departmentName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminCourseModelImpl implements _AdminCourseModel {
  const _$AdminCourseModelImpl({
    required this.courseId,
    required this.courseName,
    required this.courseCode,
    required this.durationSemesters,
    required this.departmentId,
    required this.departmentName,
  });

  factory _$AdminCourseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminCourseModelImplFromJson(json);

  @override
  final int courseId;
  @override
  final String courseName;
  @override
  final String courseCode;
  @override
  final int durationSemesters;
  @override
  final int departmentId;
  @override
  final String departmentName;

  @override
  String toString() {
    return 'AdminCourseModel(courseId: $courseId, courseName: $courseName, courseCode: $courseCode, durationSemesters: $durationSemesters, departmentId: $departmentId, departmentName: $departmentName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminCourseModelImpl &&
            (identical(other.courseId, courseId) ||
                other.courseId == courseId) &&
            (identical(other.courseName, courseName) ||
                other.courseName == courseName) &&
            (identical(other.courseCode, courseCode) ||
                other.courseCode == courseCode) &&
            (identical(other.durationSemesters, durationSemesters) ||
                other.durationSemesters == durationSemesters) &&
            (identical(other.departmentId, departmentId) ||
                other.departmentId == departmentId) &&
            (identical(other.departmentName, departmentName) ||
                other.departmentName == departmentName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    courseId,
    courseName,
    courseCode,
    durationSemesters,
    departmentId,
    departmentName,
  );

  /// Create a copy of AdminCourseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminCourseModelImplCopyWith<_$AdminCourseModelImpl> get copyWith =>
      __$$AdminCourseModelImplCopyWithImpl<_$AdminCourseModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminCourseModelImplToJson(this);
  }
}

abstract class _AdminCourseModel implements AdminCourseModel {
  const factory _AdminCourseModel({
    required final int courseId,
    required final String courseName,
    required final String courseCode,
    required final int durationSemesters,
    required final int departmentId,
    required final String departmentName,
  }) = _$AdminCourseModelImpl;

  factory _AdminCourseModel.fromJson(Map<String, dynamic> json) =
      _$AdminCourseModelImpl.fromJson;

  @override
  int get courseId;
  @override
  String get courseName;
  @override
  String get courseCode;
  @override
  int get durationSemesters;
  @override
  int get departmentId;
  @override
  String get departmentName;

  /// Create a copy of AdminCourseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminCourseModelImplCopyWith<_$AdminCourseModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
