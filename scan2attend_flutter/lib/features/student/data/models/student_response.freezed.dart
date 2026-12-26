// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

StudentResponseModel _$StudentResponseModelFromJson(Map<String, dynamic> json) {
  return _StudentResponseModel.fromJson(json);
}

/// @nodoc
mixin _$StudentResponseModel {
  int get studentId => throw _privateConstructorUsedError;
  int get userId => throw _privateConstructorUsedError;
  String get registerNumber => throw _privateConstructorUsedError;
  int get courseId => throw _privateConstructorUsedError;
  String get courseCode => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get firstName => throw _privateConstructorUsedError;
  String get lastName => throw _privateConstructorUsedError;

  /// Serializes this StudentResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StudentResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StudentResponseModelCopyWith<StudentResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StudentResponseModelCopyWith<$Res> {
  factory $StudentResponseModelCopyWith(
    StudentResponseModel value,
    $Res Function(StudentResponseModel) then,
  ) = _$StudentResponseModelCopyWithImpl<$Res, StudentResponseModel>;
  @useResult
  $Res call({
    int studentId,
    int userId,
    String registerNumber,
    int courseId,
    String courseCode,
    String email,
    String firstName,
    String lastName,
  });
}

/// @nodoc
class _$StudentResponseModelCopyWithImpl<
  $Res,
  $Val extends StudentResponseModel
>
    implements $StudentResponseModelCopyWith<$Res> {
  _$StudentResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StudentResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? studentId = null,
    Object? userId = null,
    Object? registerNumber = null,
    Object? courseId = null,
    Object? courseCode = null,
    Object? email = null,
    Object? firstName = null,
    Object? lastName = null,
  }) {
    return _then(
      _value.copyWith(
            studentId: null == studentId
                ? _value.studentId
                : studentId // ignore: cast_nullable_to_non_nullable
                      as int,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as int,
            registerNumber: null == registerNumber
                ? _value.registerNumber
                : registerNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            courseId: null == courseId
                ? _value.courseId
                : courseId // ignore: cast_nullable_to_non_nullable
                      as int,
            courseCode: null == courseCode
                ? _value.courseCode
                : courseCode // ignore: cast_nullable_to_non_nullable
                      as String,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            firstName: null == firstName
                ? _value.firstName
                : firstName // ignore: cast_nullable_to_non_nullable
                      as String,
            lastName: null == lastName
                ? _value.lastName
                : lastName // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StudentResponseModelImplCopyWith<$Res>
    implements $StudentResponseModelCopyWith<$Res> {
  factory _$$StudentResponseModelImplCopyWith(
    _$StudentResponseModelImpl value,
    $Res Function(_$StudentResponseModelImpl) then,
  ) = __$$StudentResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int studentId,
    int userId,
    String registerNumber,
    int courseId,
    String courseCode,
    String email,
    String firstName,
    String lastName,
  });
}

/// @nodoc
class __$$StudentResponseModelImplCopyWithImpl<$Res>
    extends _$StudentResponseModelCopyWithImpl<$Res, _$StudentResponseModelImpl>
    implements _$$StudentResponseModelImplCopyWith<$Res> {
  __$$StudentResponseModelImplCopyWithImpl(
    _$StudentResponseModelImpl _value,
    $Res Function(_$StudentResponseModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StudentResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? studentId = null,
    Object? userId = null,
    Object? registerNumber = null,
    Object? courseId = null,
    Object? courseCode = null,
    Object? email = null,
    Object? firstName = null,
    Object? lastName = null,
  }) {
    return _then(
      _$StudentResponseModelImpl(
        studentId: null == studentId
            ? _value.studentId
            : studentId // ignore: cast_nullable_to_non_nullable
                  as int,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as int,
        registerNumber: null == registerNumber
            ? _value.registerNumber
            : registerNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        courseId: null == courseId
            ? _value.courseId
            : courseId // ignore: cast_nullable_to_non_nullable
                  as int,
        courseCode: null == courseCode
            ? _value.courseCode
            : courseCode // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        firstName: null == firstName
            ? _value.firstName
            : firstName // ignore: cast_nullable_to_non_nullable
                  as String,
        lastName: null == lastName
            ? _value.lastName
            : lastName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StudentResponseModelImpl implements _StudentResponseModel {
  const _$StudentResponseModelImpl({
    required this.studentId,
    required this.userId,
    required this.registerNumber,
    required this.courseId,
    required this.courseCode,
    required this.email,
    required this.firstName,
    required this.lastName,
  });

  factory _$StudentResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$StudentResponseModelImplFromJson(json);

  @override
  final int studentId;
  @override
  final int userId;
  @override
  final String registerNumber;
  @override
  final int courseId;
  @override
  final String courseCode;
  @override
  final String email;
  @override
  final String firstName;
  @override
  final String lastName;

  @override
  String toString() {
    return 'StudentResponseModel(studentId: $studentId, userId: $userId, registerNumber: $registerNumber, courseId: $courseId, courseCode: $courseCode, email: $email, firstName: $firstName, lastName: $lastName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StudentResponseModelImpl &&
            (identical(other.studentId, studentId) ||
                other.studentId == studentId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.registerNumber, registerNumber) ||
                other.registerNumber == registerNumber) &&
            (identical(other.courseId, courseId) ||
                other.courseId == courseId) &&
            (identical(other.courseCode, courseCode) ||
                other.courseCode == courseCode) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    studentId,
    userId,
    registerNumber,
    courseId,
    courseCode,
    email,
    firstName,
    lastName,
  );

  /// Create a copy of StudentResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StudentResponseModelImplCopyWith<_$StudentResponseModelImpl>
  get copyWith =>
      __$$StudentResponseModelImplCopyWithImpl<_$StudentResponseModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$StudentResponseModelImplToJson(this);
  }
}

abstract class _StudentResponseModel implements StudentResponseModel {
  const factory _StudentResponseModel({
    required final int studentId,
    required final int userId,
    required final String registerNumber,
    required final int courseId,
    required final String courseCode,
    required final String email,
    required final String firstName,
    required final String lastName,
  }) = _$StudentResponseModelImpl;

  factory _StudentResponseModel.fromJson(Map<String, dynamic> json) =
      _$StudentResponseModelImpl.fromJson;

  @override
  int get studentId;
  @override
  int get userId;
  @override
  String get registerNumber;
  @override
  int get courseId;
  @override
  String get courseCode;
  @override
  String get email;
  @override
  String get firstName;
  @override
  String get lastName;

  /// Create a copy of StudentResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StudentResponseModelImplCopyWith<_$StudentResponseModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
