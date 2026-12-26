// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AttendanceResponseModel _$AttendanceResponseModelFromJson(
  Map<String, dynamic> json,
) {
  return _AttendanceResponseModel.fromJson(json);
}

/// @nodoc
mixin _$AttendanceResponseModel {
  int get attendanceId => throw _privateConstructorUsedError;
  int get sessionId => throw _privateConstructorUsedError;
  int get studentId => throw _privateConstructorUsedError;
  String get studentName => throw _privateConstructorUsedError;
  String get registerNumber => throw _privateConstructorUsedError;
  String get courseName => throw _privateConstructorUsedError;
  String get sectionName => throw _privateConstructorUsedError;
  String get semesterName => throw _privateConstructorUsedError;
  String get academicYearLabel => throw _privateConstructorUsedError;
  String get facultyName => throw _privateConstructorUsedError;
  String get subjectCode => throw _privateConstructorUsedError;
  String get subjectName => throw _privateConstructorUsedError;
  String get attendanceTime => throw _privateConstructorUsedError;
  String get status =>
      throw _privateConstructorUsedError; // PRESENT, ABSENT, EXCUSED
  String? get remark => throw _privateConstructorUsedError;

  /// Serializes this AttendanceResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AttendanceResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AttendanceResponseModelCopyWith<AttendanceResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AttendanceResponseModelCopyWith<$Res> {
  factory $AttendanceResponseModelCopyWith(
    AttendanceResponseModel value,
    $Res Function(AttendanceResponseModel) then,
  ) = _$AttendanceResponseModelCopyWithImpl<$Res, AttendanceResponseModel>;
  @useResult
  $Res call({
    int attendanceId,
    int sessionId,
    int studentId,
    String studentName,
    String registerNumber,
    String courseName,
    String sectionName,
    String semesterName,
    String academicYearLabel,
    String facultyName,
    String subjectCode,
    String subjectName,
    String attendanceTime,
    String status,
    String? remark,
  });
}

/// @nodoc
class _$AttendanceResponseModelCopyWithImpl<
  $Res,
  $Val extends AttendanceResponseModel
>
    implements $AttendanceResponseModelCopyWith<$Res> {
  _$AttendanceResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AttendanceResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? attendanceId = null,
    Object? sessionId = null,
    Object? studentId = null,
    Object? studentName = null,
    Object? registerNumber = null,
    Object? courseName = null,
    Object? sectionName = null,
    Object? semesterName = null,
    Object? academicYearLabel = null,
    Object? facultyName = null,
    Object? subjectCode = null,
    Object? subjectName = null,
    Object? attendanceTime = null,
    Object? status = null,
    Object? remark = freezed,
  }) {
    return _then(
      _value.copyWith(
            attendanceId: null == attendanceId
                ? _value.attendanceId
                : attendanceId // ignore: cast_nullable_to_non_nullable
                      as int,
            sessionId: null == sessionId
                ? _value.sessionId
                : sessionId // ignore: cast_nullable_to_non_nullable
                      as int,
            studentId: null == studentId
                ? _value.studentId
                : studentId // ignore: cast_nullable_to_non_nullable
                      as int,
            studentName: null == studentName
                ? _value.studentName
                : studentName // ignore: cast_nullable_to_non_nullable
                      as String,
            registerNumber: null == registerNumber
                ? _value.registerNumber
                : registerNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            courseName: null == courseName
                ? _value.courseName
                : courseName // ignore: cast_nullable_to_non_nullable
                      as String,
            sectionName: null == sectionName
                ? _value.sectionName
                : sectionName // ignore: cast_nullable_to_non_nullable
                      as String,
            semesterName: null == semesterName
                ? _value.semesterName
                : semesterName // ignore: cast_nullable_to_non_nullable
                      as String,
            academicYearLabel: null == academicYearLabel
                ? _value.academicYearLabel
                : academicYearLabel // ignore: cast_nullable_to_non_nullable
                      as String,
            facultyName: null == facultyName
                ? _value.facultyName
                : facultyName // ignore: cast_nullable_to_non_nullable
                      as String,
            subjectCode: null == subjectCode
                ? _value.subjectCode
                : subjectCode // ignore: cast_nullable_to_non_nullable
                      as String,
            subjectName: null == subjectName
                ? _value.subjectName
                : subjectName // ignore: cast_nullable_to_non_nullable
                      as String,
            attendanceTime: null == attendanceTime
                ? _value.attendanceTime
                : attendanceTime // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            remark: freezed == remark
                ? _value.remark
                : remark // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AttendanceResponseModelImplCopyWith<$Res>
    implements $AttendanceResponseModelCopyWith<$Res> {
  factory _$$AttendanceResponseModelImplCopyWith(
    _$AttendanceResponseModelImpl value,
    $Res Function(_$AttendanceResponseModelImpl) then,
  ) = __$$AttendanceResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int attendanceId,
    int sessionId,
    int studentId,
    String studentName,
    String registerNumber,
    String courseName,
    String sectionName,
    String semesterName,
    String academicYearLabel,
    String facultyName,
    String subjectCode,
    String subjectName,
    String attendanceTime,
    String status,
    String? remark,
  });
}

/// @nodoc
class __$$AttendanceResponseModelImplCopyWithImpl<$Res>
    extends
        _$AttendanceResponseModelCopyWithImpl<
          $Res,
          _$AttendanceResponseModelImpl
        >
    implements _$$AttendanceResponseModelImplCopyWith<$Res> {
  __$$AttendanceResponseModelImplCopyWithImpl(
    _$AttendanceResponseModelImpl _value,
    $Res Function(_$AttendanceResponseModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AttendanceResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? attendanceId = null,
    Object? sessionId = null,
    Object? studentId = null,
    Object? studentName = null,
    Object? registerNumber = null,
    Object? courseName = null,
    Object? sectionName = null,
    Object? semesterName = null,
    Object? academicYearLabel = null,
    Object? facultyName = null,
    Object? subjectCode = null,
    Object? subjectName = null,
    Object? attendanceTime = null,
    Object? status = null,
    Object? remark = freezed,
  }) {
    return _then(
      _$AttendanceResponseModelImpl(
        attendanceId: null == attendanceId
            ? _value.attendanceId
            : attendanceId // ignore: cast_nullable_to_non_nullable
                  as int,
        sessionId: null == sessionId
            ? _value.sessionId
            : sessionId // ignore: cast_nullable_to_non_nullable
                  as int,
        studentId: null == studentId
            ? _value.studentId
            : studentId // ignore: cast_nullable_to_non_nullable
                  as int,
        studentName: null == studentName
            ? _value.studentName
            : studentName // ignore: cast_nullable_to_non_nullable
                  as String,
        registerNumber: null == registerNumber
            ? _value.registerNumber
            : registerNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        courseName: null == courseName
            ? _value.courseName
            : courseName // ignore: cast_nullable_to_non_nullable
                  as String,
        sectionName: null == sectionName
            ? _value.sectionName
            : sectionName // ignore: cast_nullable_to_non_nullable
                  as String,
        semesterName: null == semesterName
            ? _value.semesterName
            : semesterName // ignore: cast_nullable_to_non_nullable
                  as String,
        academicYearLabel: null == academicYearLabel
            ? _value.academicYearLabel
            : academicYearLabel // ignore: cast_nullable_to_non_nullable
                  as String,
        facultyName: null == facultyName
            ? _value.facultyName
            : facultyName // ignore: cast_nullable_to_non_nullable
                  as String,
        subjectCode: null == subjectCode
            ? _value.subjectCode
            : subjectCode // ignore: cast_nullable_to_non_nullable
                  as String,
        subjectName: null == subjectName
            ? _value.subjectName
            : subjectName // ignore: cast_nullable_to_non_nullable
                  as String,
        attendanceTime: null == attendanceTime
            ? _value.attendanceTime
            : attendanceTime // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        remark: freezed == remark
            ? _value.remark
            : remark // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AttendanceResponseModelImpl implements _AttendanceResponseModel {
  const _$AttendanceResponseModelImpl({
    required this.attendanceId,
    required this.sessionId,
    required this.studentId,
    required this.studentName,
    required this.registerNumber,
    required this.courseName,
    required this.sectionName,
    required this.semesterName,
    required this.academicYearLabel,
    required this.facultyName,
    required this.subjectCode,
    required this.subjectName,
    required this.attendanceTime,
    required this.status,
    this.remark,
  });

  factory _$AttendanceResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AttendanceResponseModelImplFromJson(json);

  @override
  final int attendanceId;
  @override
  final int sessionId;
  @override
  final int studentId;
  @override
  final String studentName;
  @override
  final String registerNumber;
  @override
  final String courseName;
  @override
  final String sectionName;
  @override
  final String semesterName;
  @override
  final String academicYearLabel;
  @override
  final String facultyName;
  @override
  final String subjectCode;
  @override
  final String subjectName;
  @override
  final String attendanceTime;
  @override
  final String status;
  // PRESENT, ABSENT, EXCUSED
  @override
  final String? remark;

  @override
  String toString() {
    return 'AttendanceResponseModel(attendanceId: $attendanceId, sessionId: $sessionId, studentId: $studentId, studentName: $studentName, registerNumber: $registerNumber, courseName: $courseName, sectionName: $sectionName, semesterName: $semesterName, academicYearLabel: $academicYearLabel, facultyName: $facultyName, subjectCode: $subjectCode, subjectName: $subjectName, attendanceTime: $attendanceTime, status: $status, remark: $remark)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AttendanceResponseModelImpl &&
            (identical(other.attendanceId, attendanceId) ||
                other.attendanceId == attendanceId) &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            (identical(other.studentId, studentId) ||
                other.studentId == studentId) &&
            (identical(other.studentName, studentName) ||
                other.studentName == studentName) &&
            (identical(other.registerNumber, registerNumber) ||
                other.registerNumber == registerNumber) &&
            (identical(other.courseName, courseName) ||
                other.courseName == courseName) &&
            (identical(other.sectionName, sectionName) ||
                other.sectionName == sectionName) &&
            (identical(other.semesterName, semesterName) ||
                other.semesterName == semesterName) &&
            (identical(other.academicYearLabel, academicYearLabel) ||
                other.academicYearLabel == academicYearLabel) &&
            (identical(other.facultyName, facultyName) ||
                other.facultyName == facultyName) &&
            (identical(other.subjectCode, subjectCode) ||
                other.subjectCode == subjectCode) &&
            (identical(other.subjectName, subjectName) ||
                other.subjectName == subjectName) &&
            (identical(other.attendanceTime, attendanceTime) ||
                other.attendanceTime == attendanceTime) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.remark, remark) || other.remark == remark));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    attendanceId,
    sessionId,
    studentId,
    studentName,
    registerNumber,
    courseName,
    sectionName,
    semesterName,
    academicYearLabel,
    facultyName,
    subjectCode,
    subjectName,
    attendanceTime,
    status,
    remark,
  );

  /// Create a copy of AttendanceResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AttendanceResponseModelImplCopyWith<_$AttendanceResponseModelImpl>
  get copyWith =>
      __$$AttendanceResponseModelImplCopyWithImpl<
        _$AttendanceResponseModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AttendanceResponseModelImplToJson(this);
  }
}

abstract class _AttendanceResponseModel implements AttendanceResponseModel {
  const factory _AttendanceResponseModel({
    required final int attendanceId,
    required final int sessionId,
    required final int studentId,
    required final String studentName,
    required final String registerNumber,
    required final String courseName,
    required final String sectionName,
    required final String semesterName,
    required final String academicYearLabel,
    required final String facultyName,
    required final String subjectCode,
    required final String subjectName,
    required final String attendanceTime,
    required final String status,
    final String? remark,
  }) = _$AttendanceResponseModelImpl;

  factory _AttendanceResponseModel.fromJson(Map<String, dynamic> json) =
      _$AttendanceResponseModelImpl.fromJson;

  @override
  int get attendanceId;
  @override
  int get sessionId;
  @override
  int get studentId;
  @override
  String get studentName;
  @override
  String get registerNumber;
  @override
  String get courseName;
  @override
  String get sectionName;
  @override
  String get semesterName;
  @override
  String get academicYearLabel;
  @override
  String get facultyName;
  @override
  String get subjectCode;
  @override
  String get subjectName;
  @override
  String get attendanceTime;
  @override
  String get status; // PRESENT, ABSENT, EXCUSED
  @override
  String? get remark;

  /// Create a copy of AttendanceResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AttendanceResponseModelImplCopyWith<_$AttendanceResponseModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
