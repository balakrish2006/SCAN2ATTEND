// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_reports_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

StudentAttendanceReportModel _$StudentAttendanceReportModelFromJson(
  Map<String, dynamic> json,
) {
  return _StudentAttendanceReportModel.fromJson(json);
}

/// @nodoc
mixin _$StudentAttendanceReportModel {
  int get studentId => throw _privateConstructorUsedError;
  String get studentName => throw _privateConstructorUsedError;
  String get registerNumber => throw _privateConstructorUsedError;
  String get course => throw _privateConstructorUsedError;
  String get department => throw _privateConstructorUsedError;
  String get semester => throw _privateConstructorUsedError;
  String get section => throw _privateConstructorUsedError;
  String get academicYear => throw _privateConstructorUsedError;
  int get totalClasses => throw _privateConstructorUsedError;
  int get presentClasses => throw _privateConstructorUsedError;
  int get absentClasses => throw _privateConstructorUsedError;
  int get excusedClasses => throw _privateConstructorUsedError;
  double get attendancePercentage => throw _privateConstructorUsedError;

  /// Serializes this StudentAttendanceReportModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StudentAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StudentAttendanceReportModelCopyWith<StudentAttendanceReportModel>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StudentAttendanceReportModelCopyWith<$Res> {
  factory $StudentAttendanceReportModelCopyWith(
    StudentAttendanceReportModel value,
    $Res Function(StudentAttendanceReportModel) then,
  ) =
      _$StudentAttendanceReportModelCopyWithImpl<
        $Res,
        StudentAttendanceReportModel
      >;
  @useResult
  $Res call({
    int studentId,
    String studentName,
    String registerNumber,
    String course,
    String department,
    String semester,
    String section,
    String academicYear,
    int totalClasses,
    int presentClasses,
    int absentClasses,
    int excusedClasses,
    double attendancePercentage,
  });
}

/// @nodoc
class _$StudentAttendanceReportModelCopyWithImpl<
  $Res,
  $Val extends StudentAttendanceReportModel
>
    implements $StudentAttendanceReportModelCopyWith<$Res> {
  _$StudentAttendanceReportModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StudentAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? studentId = null,
    Object? studentName = null,
    Object? registerNumber = null,
    Object? course = null,
    Object? department = null,
    Object? semester = null,
    Object? section = null,
    Object? academicYear = null,
    Object? totalClasses = null,
    Object? presentClasses = null,
    Object? absentClasses = null,
    Object? excusedClasses = null,
    Object? attendancePercentage = null,
  }) {
    return _then(
      _value.copyWith(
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
            course: null == course
                ? _value.course
                : course // ignore: cast_nullable_to_non_nullable
                      as String,
            department: null == department
                ? _value.department
                : department // ignore: cast_nullable_to_non_nullable
                      as String,
            semester: null == semester
                ? _value.semester
                : semester // ignore: cast_nullable_to_non_nullable
                      as String,
            section: null == section
                ? _value.section
                : section // ignore: cast_nullable_to_non_nullable
                      as String,
            academicYear: null == academicYear
                ? _value.academicYear
                : academicYear // ignore: cast_nullable_to_non_nullable
                      as String,
            totalClasses: null == totalClasses
                ? _value.totalClasses
                : totalClasses // ignore: cast_nullable_to_non_nullable
                      as int,
            presentClasses: null == presentClasses
                ? _value.presentClasses
                : presentClasses // ignore: cast_nullable_to_non_nullable
                      as int,
            absentClasses: null == absentClasses
                ? _value.absentClasses
                : absentClasses // ignore: cast_nullable_to_non_nullable
                      as int,
            excusedClasses: null == excusedClasses
                ? _value.excusedClasses
                : excusedClasses // ignore: cast_nullable_to_non_nullable
                      as int,
            attendancePercentage: null == attendancePercentage
                ? _value.attendancePercentage
                : attendancePercentage // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StudentAttendanceReportModelImplCopyWith<$Res>
    implements $StudentAttendanceReportModelCopyWith<$Res> {
  factory _$$StudentAttendanceReportModelImplCopyWith(
    _$StudentAttendanceReportModelImpl value,
    $Res Function(_$StudentAttendanceReportModelImpl) then,
  ) = __$$StudentAttendanceReportModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int studentId,
    String studentName,
    String registerNumber,
    String course,
    String department,
    String semester,
    String section,
    String academicYear,
    int totalClasses,
    int presentClasses,
    int absentClasses,
    int excusedClasses,
    double attendancePercentage,
  });
}

/// @nodoc
class __$$StudentAttendanceReportModelImplCopyWithImpl<$Res>
    extends
        _$StudentAttendanceReportModelCopyWithImpl<
          $Res,
          _$StudentAttendanceReportModelImpl
        >
    implements _$$StudentAttendanceReportModelImplCopyWith<$Res> {
  __$$StudentAttendanceReportModelImplCopyWithImpl(
    _$StudentAttendanceReportModelImpl _value,
    $Res Function(_$StudentAttendanceReportModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StudentAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? studentId = null,
    Object? studentName = null,
    Object? registerNumber = null,
    Object? course = null,
    Object? department = null,
    Object? semester = null,
    Object? section = null,
    Object? academicYear = null,
    Object? totalClasses = null,
    Object? presentClasses = null,
    Object? absentClasses = null,
    Object? excusedClasses = null,
    Object? attendancePercentage = null,
  }) {
    return _then(
      _$StudentAttendanceReportModelImpl(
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
        course: null == course
            ? _value.course
            : course // ignore: cast_nullable_to_non_nullable
                  as String,
        department: null == department
            ? _value.department
            : department // ignore: cast_nullable_to_non_nullable
                  as String,
        semester: null == semester
            ? _value.semester
            : semester // ignore: cast_nullable_to_non_nullable
                  as String,
        section: null == section
            ? _value.section
            : section // ignore: cast_nullable_to_non_nullable
                  as String,
        academicYear: null == academicYear
            ? _value.academicYear
            : academicYear // ignore: cast_nullable_to_non_nullable
                  as String,
        totalClasses: null == totalClasses
            ? _value.totalClasses
            : totalClasses // ignore: cast_nullable_to_non_nullable
                  as int,
        presentClasses: null == presentClasses
            ? _value.presentClasses
            : presentClasses // ignore: cast_nullable_to_non_nullable
                  as int,
        absentClasses: null == absentClasses
            ? _value.absentClasses
            : absentClasses // ignore: cast_nullable_to_non_nullable
                  as int,
        excusedClasses: null == excusedClasses
            ? _value.excusedClasses
            : excusedClasses // ignore: cast_nullable_to_non_nullable
                  as int,
        attendancePercentage: null == attendancePercentage
            ? _value.attendancePercentage
            : attendancePercentage // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StudentAttendanceReportModelImpl
    implements _StudentAttendanceReportModel {
  const _$StudentAttendanceReportModelImpl({
    required this.studentId,
    required this.studentName,
    required this.registerNumber,
    required this.course,
    required this.department,
    required this.semester,
    required this.section,
    required this.academicYear,
    required this.totalClasses,
    required this.presentClasses,
    required this.absentClasses,
    required this.excusedClasses,
    required this.attendancePercentage,
  });

  factory _$StudentAttendanceReportModelImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$StudentAttendanceReportModelImplFromJson(json);

  @override
  final int studentId;
  @override
  final String studentName;
  @override
  final String registerNumber;
  @override
  final String course;
  @override
  final String department;
  @override
  final String semester;
  @override
  final String section;
  @override
  final String academicYear;
  @override
  final int totalClasses;
  @override
  final int presentClasses;
  @override
  final int absentClasses;
  @override
  final int excusedClasses;
  @override
  final double attendancePercentage;

  @override
  String toString() {
    return 'StudentAttendanceReportModel(studentId: $studentId, studentName: $studentName, registerNumber: $registerNumber, course: $course, department: $department, semester: $semester, section: $section, academicYear: $academicYear, totalClasses: $totalClasses, presentClasses: $presentClasses, absentClasses: $absentClasses, excusedClasses: $excusedClasses, attendancePercentage: $attendancePercentage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StudentAttendanceReportModelImpl &&
            (identical(other.studentId, studentId) ||
                other.studentId == studentId) &&
            (identical(other.studentName, studentName) ||
                other.studentName == studentName) &&
            (identical(other.registerNumber, registerNumber) ||
                other.registerNumber == registerNumber) &&
            (identical(other.course, course) || other.course == course) &&
            (identical(other.department, department) ||
                other.department == department) &&
            (identical(other.semester, semester) ||
                other.semester == semester) &&
            (identical(other.section, section) || other.section == section) &&
            (identical(other.academicYear, academicYear) ||
                other.academicYear == academicYear) &&
            (identical(other.totalClasses, totalClasses) ||
                other.totalClasses == totalClasses) &&
            (identical(other.presentClasses, presentClasses) ||
                other.presentClasses == presentClasses) &&
            (identical(other.absentClasses, absentClasses) ||
                other.absentClasses == absentClasses) &&
            (identical(other.excusedClasses, excusedClasses) ||
                other.excusedClasses == excusedClasses) &&
            (identical(other.attendancePercentage, attendancePercentage) ||
                other.attendancePercentage == attendancePercentage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    studentId,
    studentName,
    registerNumber,
    course,
    department,
    semester,
    section,
    academicYear,
    totalClasses,
    presentClasses,
    absentClasses,
    excusedClasses,
    attendancePercentage,
  );

  /// Create a copy of StudentAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StudentAttendanceReportModelImplCopyWith<
    _$StudentAttendanceReportModelImpl
  >
  get copyWith =>
      __$$StudentAttendanceReportModelImplCopyWithImpl<
        _$StudentAttendanceReportModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StudentAttendanceReportModelImplToJson(this);
  }
}

abstract class _StudentAttendanceReportModel
    implements StudentAttendanceReportModel {
  const factory _StudentAttendanceReportModel({
    required final int studentId,
    required final String studentName,
    required final String registerNumber,
    required final String course,
    required final String department,
    required final String semester,
    required final String section,
    required final String academicYear,
    required final int totalClasses,
    required final int presentClasses,
    required final int absentClasses,
    required final int excusedClasses,
    required final double attendancePercentage,
  }) = _$StudentAttendanceReportModelImpl;

  factory _StudentAttendanceReportModel.fromJson(Map<String, dynamic> json) =
      _$StudentAttendanceReportModelImpl.fromJson;

  @override
  int get studentId;
  @override
  String get studentName;
  @override
  String get registerNumber;
  @override
  String get course;
  @override
  String get department;
  @override
  String get semester;
  @override
  String get section;
  @override
  String get academicYear;
  @override
  int get totalClasses;
  @override
  int get presentClasses;
  @override
  int get absentClasses;
  @override
  int get excusedClasses;
  @override
  double get attendancePercentage;

  /// Create a copy of StudentAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StudentAttendanceReportModelImplCopyWith<
    _$StudentAttendanceReportModelImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

FacultyAttendanceReportModel _$FacultyAttendanceReportModelFromJson(
  Map<String, dynamic> json,
) {
  return _FacultyAttendanceReportModel.fromJson(json);
}

/// @nodoc
mixin _$FacultyAttendanceReportModel {
  int get facultyId => throw _privateConstructorUsedError;
  String get facultyName => throw _privateConstructorUsedError;
  int get totalSessions => throw _privateConstructorUsedError;
  int get totalStudents => throw _privateConstructorUsedError;
  double get averageAttendancePercentage => throw _privateConstructorUsedError;
  int get totalSubjects => throw _privateConstructorUsedError;

  /// Serializes this FacultyAttendanceReportModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FacultyAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FacultyAttendanceReportModelCopyWith<FacultyAttendanceReportModel>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FacultyAttendanceReportModelCopyWith<$Res> {
  factory $FacultyAttendanceReportModelCopyWith(
    FacultyAttendanceReportModel value,
    $Res Function(FacultyAttendanceReportModel) then,
  ) =
      _$FacultyAttendanceReportModelCopyWithImpl<
        $Res,
        FacultyAttendanceReportModel
      >;
  @useResult
  $Res call({
    int facultyId,
    String facultyName,
    int totalSessions,
    int totalStudents,
    double averageAttendancePercentage,
    int totalSubjects,
  });
}

/// @nodoc
class _$FacultyAttendanceReportModelCopyWithImpl<
  $Res,
  $Val extends FacultyAttendanceReportModel
>
    implements $FacultyAttendanceReportModelCopyWith<$Res> {
  _$FacultyAttendanceReportModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FacultyAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? facultyId = null,
    Object? facultyName = null,
    Object? totalSessions = null,
    Object? totalStudents = null,
    Object? averageAttendancePercentage = null,
    Object? totalSubjects = null,
  }) {
    return _then(
      _value.copyWith(
            facultyId: null == facultyId
                ? _value.facultyId
                : facultyId // ignore: cast_nullable_to_non_nullable
                      as int,
            facultyName: null == facultyName
                ? _value.facultyName
                : facultyName // ignore: cast_nullable_to_non_nullable
                      as String,
            totalSessions: null == totalSessions
                ? _value.totalSessions
                : totalSessions // ignore: cast_nullable_to_non_nullable
                      as int,
            totalStudents: null == totalStudents
                ? _value.totalStudents
                : totalStudents // ignore: cast_nullable_to_non_nullable
                      as int,
            averageAttendancePercentage: null == averageAttendancePercentage
                ? _value.averageAttendancePercentage
                : averageAttendancePercentage // ignore: cast_nullable_to_non_nullable
                      as double,
            totalSubjects: null == totalSubjects
                ? _value.totalSubjects
                : totalSubjects // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FacultyAttendanceReportModelImplCopyWith<$Res>
    implements $FacultyAttendanceReportModelCopyWith<$Res> {
  factory _$$FacultyAttendanceReportModelImplCopyWith(
    _$FacultyAttendanceReportModelImpl value,
    $Res Function(_$FacultyAttendanceReportModelImpl) then,
  ) = __$$FacultyAttendanceReportModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int facultyId,
    String facultyName,
    int totalSessions,
    int totalStudents,
    double averageAttendancePercentage,
    int totalSubjects,
  });
}

/// @nodoc
class __$$FacultyAttendanceReportModelImplCopyWithImpl<$Res>
    extends
        _$FacultyAttendanceReportModelCopyWithImpl<
          $Res,
          _$FacultyAttendanceReportModelImpl
        >
    implements _$$FacultyAttendanceReportModelImplCopyWith<$Res> {
  __$$FacultyAttendanceReportModelImplCopyWithImpl(
    _$FacultyAttendanceReportModelImpl _value,
    $Res Function(_$FacultyAttendanceReportModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FacultyAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? facultyId = null,
    Object? facultyName = null,
    Object? totalSessions = null,
    Object? totalStudents = null,
    Object? averageAttendancePercentage = null,
    Object? totalSubjects = null,
  }) {
    return _then(
      _$FacultyAttendanceReportModelImpl(
        facultyId: null == facultyId
            ? _value.facultyId
            : facultyId // ignore: cast_nullable_to_non_nullable
                  as int,
        facultyName: null == facultyName
            ? _value.facultyName
            : facultyName // ignore: cast_nullable_to_non_nullable
                  as String,
        totalSessions: null == totalSessions
            ? _value.totalSessions
            : totalSessions // ignore: cast_nullable_to_non_nullable
                  as int,
        totalStudents: null == totalStudents
            ? _value.totalStudents
            : totalStudents // ignore: cast_nullable_to_non_nullable
                  as int,
        averageAttendancePercentage: null == averageAttendancePercentage
            ? _value.averageAttendancePercentage
            : averageAttendancePercentage // ignore: cast_nullable_to_non_nullable
                  as double,
        totalSubjects: null == totalSubjects
            ? _value.totalSubjects
            : totalSubjects // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FacultyAttendanceReportModelImpl
    implements _FacultyAttendanceReportModel {
  const _$FacultyAttendanceReportModelImpl({
    required this.facultyId,
    required this.facultyName,
    required this.totalSessions,
    required this.totalStudents,
    required this.averageAttendancePercentage,
    required this.totalSubjects,
  });

  factory _$FacultyAttendanceReportModelImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$FacultyAttendanceReportModelImplFromJson(json);

  @override
  final int facultyId;
  @override
  final String facultyName;
  @override
  final int totalSessions;
  @override
  final int totalStudents;
  @override
  final double averageAttendancePercentage;
  @override
  final int totalSubjects;

  @override
  String toString() {
    return 'FacultyAttendanceReportModel(facultyId: $facultyId, facultyName: $facultyName, totalSessions: $totalSessions, totalStudents: $totalStudents, averageAttendancePercentage: $averageAttendancePercentage, totalSubjects: $totalSubjects)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FacultyAttendanceReportModelImpl &&
            (identical(other.facultyId, facultyId) ||
                other.facultyId == facultyId) &&
            (identical(other.facultyName, facultyName) ||
                other.facultyName == facultyName) &&
            (identical(other.totalSessions, totalSessions) ||
                other.totalSessions == totalSessions) &&
            (identical(other.totalStudents, totalStudents) ||
                other.totalStudents == totalStudents) &&
            (identical(
                  other.averageAttendancePercentage,
                  averageAttendancePercentage,
                ) ||
                other.averageAttendancePercentage ==
                    averageAttendancePercentage) &&
            (identical(other.totalSubjects, totalSubjects) ||
                other.totalSubjects == totalSubjects));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    facultyId,
    facultyName,
    totalSessions,
    totalStudents,
    averageAttendancePercentage,
    totalSubjects,
  );

  /// Create a copy of FacultyAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FacultyAttendanceReportModelImplCopyWith<
    _$FacultyAttendanceReportModelImpl
  >
  get copyWith =>
      __$$FacultyAttendanceReportModelImplCopyWithImpl<
        _$FacultyAttendanceReportModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FacultyAttendanceReportModelImplToJson(this);
  }
}

abstract class _FacultyAttendanceReportModel
    implements FacultyAttendanceReportModel {
  const factory _FacultyAttendanceReportModel({
    required final int facultyId,
    required final String facultyName,
    required final int totalSessions,
    required final int totalStudents,
    required final double averageAttendancePercentage,
    required final int totalSubjects,
  }) = _$FacultyAttendanceReportModelImpl;

  factory _FacultyAttendanceReportModel.fromJson(Map<String, dynamic> json) =
      _$FacultyAttendanceReportModelImpl.fromJson;

  @override
  int get facultyId;
  @override
  String get facultyName;
  @override
  int get totalSessions;
  @override
  int get totalStudents;
  @override
  double get averageAttendancePercentage;
  @override
  int get totalSubjects;

  /// Create a copy of FacultyAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FacultyAttendanceReportModelImplCopyWith<
    _$FacultyAttendanceReportModelImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

SubjectAttendanceReportModel _$SubjectAttendanceReportModelFromJson(
  Map<String, dynamic> json,
) {
  return _SubjectAttendanceReportModel.fromJson(json);
}

/// @nodoc
mixin _$SubjectAttendanceReportModel {
  int get subjectId => throw _privateConstructorUsedError;
  String get subjectCode => throw _privateConstructorUsedError;
  String get subjectName => throw _privateConstructorUsedError;
  String get facultyName => throw _privateConstructorUsedError;
  int get totalClasses => throw _privateConstructorUsedError;
  int get presentClasses => throw _privateConstructorUsedError;
  int get absentClasses => throw _privateConstructorUsedError;
  double get attendancePercentage => throw _privateConstructorUsedError;

  /// Serializes this SubjectAttendanceReportModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubjectAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubjectAttendanceReportModelCopyWith<SubjectAttendanceReportModel>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubjectAttendanceReportModelCopyWith<$Res> {
  factory $SubjectAttendanceReportModelCopyWith(
    SubjectAttendanceReportModel value,
    $Res Function(SubjectAttendanceReportModel) then,
  ) =
      _$SubjectAttendanceReportModelCopyWithImpl<
        $Res,
        SubjectAttendanceReportModel
      >;
  @useResult
  $Res call({
    int subjectId,
    String subjectCode,
    String subjectName,
    String facultyName,
    int totalClasses,
    int presentClasses,
    int absentClasses,
    double attendancePercentage,
  });
}

/// @nodoc
class _$SubjectAttendanceReportModelCopyWithImpl<
  $Res,
  $Val extends SubjectAttendanceReportModel
>
    implements $SubjectAttendanceReportModelCopyWith<$Res> {
  _$SubjectAttendanceReportModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubjectAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subjectId = null,
    Object? subjectCode = null,
    Object? subjectName = null,
    Object? facultyName = null,
    Object? totalClasses = null,
    Object? presentClasses = null,
    Object? absentClasses = null,
    Object? attendancePercentage = null,
  }) {
    return _then(
      _value.copyWith(
            subjectId: null == subjectId
                ? _value.subjectId
                : subjectId // ignore: cast_nullable_to_non_nullable
                      as int,
            subjectCode: null == subjectCode
                ? _value.subjectCode
                : subjectCode // ignore: cast_nullable_to_non_nullable
                      as String,
            subjectName: null == subjectName
                ? _value.subjectName
                : subjectName // ignore: cast_nullable_to_non_nullable
                      as String,
            facultyName: null == facultyName
                ? _value.facultyName
                : facultyName // ignore: cast_nullable_to_non_nullable
                      as String,
            totalClasses: null == totalClasses
                ? _value.totalClasses
                : totalClasses // ignore: cast_nullable_to_non_nullable
                      as int,
            presentClasses: null == presentClasses
                ? _value.presentClasses
                : presentClasses // ignore: cast_nullable_to_non_nullable
                      as int,
            absentClasses: null == absentClasses
                ? _value.absentClasses
                : absentClasses // ignore: cast_nullable_to_non_nullable
                      as int,
            attendancePercentage: null == attendancePercentage
                ? _value.attendancePercentage
                : attendancePercentage // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SubjectAttendanceReportModelImplCopyWith<$Res>
    implements $SubjectAttendanceReportModelCopyWith<$Res> {
  factory _$$SubjectAttendanceReportModelImplCopyWith(
    _$SubjectAttendanceReportModelImpl value,
    $Res Function(_$SubjectAttendanceReportModelImpl) then,
  ) = __$$SubjectAttendanceReportModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int subjectId,
    String subjectCode,
    String subjectName,
    String facultyName,
    int totalClasses,
    int presentClasses,
    int absentClasses,
    double attendancePercentage,
  });
}

/// @nodoc
class __$$SubjectAttendanceReportModelImplCopyWithImpl<$Res>
    extends
        _$SubjectAttendanceReportModelCopyWithImpl<
          $Res,
          _$SubjectAttendanceReportModelImpl
        >
    implements _$$SubjectAttendanceReportModelImplCopyWith<$Res> {
  __$$SubjectAttendanceReportModelImplCopyWithImpl(
    _$SubjectAttendanceReportModelImpl _value,
    $Res Function(_$SubjectAttendanceReportModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubjectAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subjectId = null,
    Object? subjectCode = null,
    Object? subjectName = null,
    Object? facultyName = null,
    Object? totalClasses = null,
    Object? presentClasses = null,
    Object? absentClasses = null,
    Object? attendancePercentage = null,
  }) {
    return _then(
      _$SubjectAttendanceReportModelImpl(
        subjectId: null == subjectId
            ? _value.subjectId
            : subjectId // ignore: cast_nullable_to_non_nullable
                  as int,
        subjectCode: null == subjectCode
            ? _value.subjectCode
            : subjectCode // ignore: cast_nullable_to_non_nullable
                  as String,
        subjectName: null == subjectName
            ? _value.subjectName
            : subjectName // ignore: cast_nullable_to_non_nullable
                  as String,
        facultyName: null == facultyName
            ? _value.facultyName
            : facultyName // ignore: cast_nullable_to_non_nullable
                  as String,
        totalClasses: null == totalClasses
            ? _value.totalClasses
            : totalClasses // ignore: cast_nullable_to_non_nullable
                  as int,
        presentClasses: null == presentClasses
            ? _value.presentClasses
            : presentClasses // ignore: cast_nullable_to_non_nullable
                  as int,
        absentClasses: null == absentClasses
            ? _value.absentClasses
            : absentClasses // ignore: cast_nullable_to_non_nullable
                  as int,
        attendancePercentage: null == attendancePercentage
            ? _value.attendancePercentage
            : attendancePercentage // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubjectAttendanceReportModelImpl
    implements _SubjectAttendanceReportModel {
  const _$SubjectAttendanceReportModelImpl({
    required this.subjectId,
    required this.subjectCode,
    required this.subjectName,
    required this.facultyName,
    required this.totalClasses,
    required this.presentClasses,
    required this.absentClasses,
    required this.attendancePercentage,
  });

  factory _$SubjectAttendanceReportModelImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$SubjectAttendanceReportModelImplFromJson(json);

  @override
  final int subjectId;
  @override
  final String subjectCode;
  @override
  final String subjectName;
  @override
  final String facultyName;
  @override
  final int totalClasses;
  @override
  final int presentClasses;
  @override
  final int absentClasses;
  @override
  final double attendancePercentage;

  @override
  String toString() {
    return 'SubjectAttendanceReportModel(subjectId: $subjectId, subjectCode: $subjectCode, subjectName: $subjectName, facultyName: $facultyName, totalClasses: $totalClasses, presentClasses: $presentClasses, absentClasses: $absentClasses, attendancePercentage: $attendancePercentage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubjectAttendanceReportModelImpl &&
            (identical(other.subjectId, subjectId) ||
                other.subjectId == subjectId) &&
            (identical(other.subjectCode, subjectCode) ||
                other.subjectCode == subjectCode) &&
            (identical(other.subjectName, subjectName) ||
                other.subjectName == subjectName) &&
            (identical(other.facultyName, facultyName) ||
                other.facultyName == facultyName) &&
            (identical(other.totalClasses, totalClasses) ||
                other.totalClasses == totalClasses) &&
            (identical(other.presentClasses, presentClasses) ||
                other.presentClasses == presentClasses) &&
            (identical(other.absentClasses, absentClasses) ||
                other.absentClasses == absentClasses) &&
            (identical(other.attendancePercentage, attendancePercentage) ||
                other.attendancePercentage == attendancePercentage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    subjectId,
    subjectCode,
    subjectName,
    facultyName,
    totalClasses,
    presentClasses,
    absentClasses,
    attendancePercentage,
  );

  /// Create a copy of SubjectAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubjectAttendanceReportModelImplCopyWith<
    _$SubjectAttendanceReportModelImpl
  >
  get copyWith =>
      __$$SubjectAttendanceReportModelImplCopyWithImpl<
        _$SubjectAttendanceReportModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubjectAttendanceReportModelImplToJson(this);
  }
}

abstract class _SubjectAttendanceReportModel
    implements SubjectAttendanceReportModel {
  const factory _SubjectAttendanceReportModel({
    required final int subjectId,
    required final String subjectCode,
    required final String subjectName,
    required final String facultyName,
    required final int totalClasses,
    required final int presentClasses,
    required final int absentClasses,
    required final double attendancePercentage,
  }) = _$SubjectAttendanceReportModelImpl;

  factory _SubjectAttendanceReportModel.fromJson(Map<String, dynamic> json) =
      _$SubjectAttendanceReportModelImpl.fromJson;

  @override
  int get subjectId;
  @override
  String get subjectCode;
  @override
  String get subjectName;
  @override
  String get facultyName;
  @override
  int get totalClasses;
  @override
  int get presentClasses;
  @override
  int get absentClasses;
  @override
  double get attendancePercentage;

  /// Create a copy of SubjectAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubjectAttendanceReportModelImplCopyWith<
    _$SubjectAttendanceReportModelImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

CourseAttendanceReportModel _$CourseAttendanceReportModelFromJson(
  Map<String, dynamic> json,
) {
  return _CourseAttendanceReportModel.fromJson(json);
}

/// @nodoc
mixin _$CourseAttendanceReportModel {
  int get courseId => throw _privateConstructorUsedError;
  String get courseName => throw _privateConstructorUsedError;
  int get totalStudents => throw _privateConstructorUsedError;
  int get totalSessions => throw _privateConstructorUsedError;
  double get averageAttendancePercentage => throw _privateConstructorUsedError;

  /// Serializes this CourseAttendanceReportModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CourseAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CourseAttendanceReportModelCopyWith<CourseAttendanceReportModel>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CourseAttendanceReportModelCopyWith<$Res> {
  factory $CourseAttendanceReportModelCopyWith(
    CourseAttendanceReportModel value,
    $Res Function(CourseAttendanceReportModel) then,
  ) =
      _$CourseAttendanceReportModelCopyWithImpl<
        $Res,
        CourseAttendanceReportModel
      >;
  @useResult
  $Res call({
    int courseId,
    String courseName,
    int totalStudents,
    int totalSessions,
    double averageAttendancePercentage,
  });
}

/// @nodoc
class _$CourseAttendanceReportModelCopyWithImpl<
  $Res,
  $Val extends CourseAttendanceReportModel
>
    implements $CourseAttendanceReportModelCopyWith<$Res> {
  _$CourseAttendanceReportModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CourseAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? courseId = null,
    Object? courseName = null,
    Object? totalStudents = null,
    Object? totalSessions = null,
    Object? averageAttendancePercentage = null,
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
            totalStudents: null == totalStudents
                ? _value.totalStudents
                : totalStudents // ignore: cast_nullable_to_non_nullable
                      as int,
            totalSessions: null == totalSessions
                ? _value.totalSessions
                : totalSessions // ignore: cast_nullable_to_non_nullable
                      as int,
            averageAttendancePercentage: null == averageAttendancePercentage
                ? _value.averageAttendancePercentage
                : averageAttendancePercentage // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CourseAttendanceReportModelImplCopyWith<$Res>
    implements $CourseAttendanceReportModelCopyWith<$Res> {
  factory _$$CourseAttendanceReportModelImplCopyWith(
    _$CourseAttendanceReportModelImpl value,
    $Res Function(_$CourseAttendanceReportModelImpl) then,
  ) = __$$CourseAttendanceReportModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int courseId,
    String courseName,
    int totalStudents,
    int totalSessions,
    double averageAttendancePercentage,
  });
}

/// @nodoc
class __$$CourseAttendanceReportModelImplCopyWithImpl<$Res>
    extends
        _$CourseAttendanceReportModelCopyWithImpl<
          $Res,
          _$CourseAttendanceReportModelImpl
        >
    implements _$$CourseAttendanceReportModelImplCopyWith<$Res> {
  __$$CourseAttendanceReportModelImplCopyWithImpl(
    _$CourseAttendanceReportModelImpl _value,
    $Res Function(_$CourseAttendanceReportModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CourseAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? courseId = null,
    Object? courseName = null,
    Object? totalStudents = null,
    Object? totalSessions = null,
    Object? averageAttendancePercentage = null,
  }) {
    return _then(
      _$CourseAttendanceReportModelImpl(
        courseId: null == courseId
            ? _value.courseId
            : courseId // ignore: cast_nullable_to_non_nullable
                  as int,
        courseName: null == courseName
            ? _value.courseName
            : courseName // ignore: cast_nullable_to_non_nullable
                  as String,
        totalStudents: null == totalStudents
            ? _value.totalStudents
            : totalStudents // ignore: cast_nullable_to_non_nullable
                  as int,
        totalSessions: null == totalSessions
            ? _value.totalSessions
            : totalSessions // ignore: cast_nullable_to_non_nullable
                  as int,
        averageAttendancePercentage: null == averageAttendancePercentage
            ? _value.averageAttendancePercentage
            : averageAttendancePercentage // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CourseAttendanceReportModelImpl
    implements _CourseAttendanceReportModel {
  const _$CourseAttendanceReportModelImpl({
    required this.courseId,
    required this.courseName,
    required this.totalStudents,
    required this.totalSessions,
    required this.averageAttendancePercentage,
  });

  factory _$CourseAttendanceReportModelImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$CourseAttendanceReportModelImplFromJson(json);

  @override
  final int courseId;
  @override
  final String courseName;
  @override
  final int totalStudents;
  @override
  final int totalSessions;
  @override
  final double averageAttendancePercentage;

  @override
  String toString() {
    return 'CourseAttendanceReportModel(courseId: $courseId, courseName: $courseName, totalStudents: $totalStudents, totalSessions: $totalSessions, averageAttendancePercentage: $averageAttendancePercentage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CourseAttendanceReportModelImpl &&
            (identical(other.courseId, courseId) ||
                other.courseId == courseId) &&
            (identical(other.courseName, courseName) ||
                other.courseName == courseName) &&
            (identical(other.totalStudents, totalStudents) ||
                other.totalStudents == totalStudents) &&
            (identical(other.totalSessions, totalSessions) ||
                other.totalSessions == totalSessions) &&
            (identical(
                  other.averageAttendancePercentage,
                  averageAttendancePercentage,
                ) ||
                other.averageAttendancePercentage ==
                    averageAttendancePercentage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    courseId,
    courseName,
    totalStudents,
    totalSessions,
    averageAttendancePercentage,
  );

  /// Create a copy of CourseAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CourseAttendanceReportModelImplCopyWith<_$CourseAttendanceReportModelImpl>
  get copyWith =>
      __$$CourseAttendanceReportModelImplCopyWithImpl<
        _$CourseAttendanceReportModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CourseAttendanceReportModelImplToJson(this);
  }
}

abstract class _CourseAttendanceReportModel
    implements CourseAttendanceReportModel {
  const factory _CourseAttendanceReportModel({
    required final int courseId,
    required final String courseName,
    required final int totalStudents,
    required final int totalSessions,
    required final double averageAttendancePercentage,
  }) = _$CourseAttendanceReportModelImpl;

  factory _CourseAttendanceReportModel.fromJson(Map<String, dynamic> json) =
      _$CourseAttendanceReportModelImpl.fromJson;

  @override
  int get courseId;
  @override
  String get courseName;
  @override
  int get totalStudents;
  @override
  int get totalSessions;
  @override
  double get averageAttendancePercentage;

  /// Create a copy of CourseAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CourseAttendanceReportModelImplCopyWith<_$CourseAttendanceReportModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

DepartmentAttendanceReportModel _$DepartmentAttendanceReportModelFromJson(
  Map<String, dynamic> json,
) {
  return _DepartmentAttendanceReportModel.fromJson(json);
}

/// @nodoc
mixin _$DepartmentAttendanceReportModel {
  int get departmentId => throw _privateConstructorUsedError;
  String get departmentName => throw _privateConstructorUsedError;
  int get totalCourses => throw _privateConstructorUsedError;
  int get totalStudents => throw _privateConstructorUsedError;
  int get totalFaculty => throw _privateConstructorUsedError;
  double get averageAttendancePercentage => throw _privateConstructorUsedError;

  /// Serializes this DepartmentAttendanceReportModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DepartmentAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DepartmentAttendanceReportModelCopyWith<DepartmentAttendanceReportModel>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DepartmentAttendanceReportModelCopyWith<$Res> {
  factory $DepartmentAttendanceReportModelCopyWith(
    DepartmentAttendanceReportModel value,
    $Res Function(DepartmentAttendanceReportModel) then,
  ) =
      _$DepartmentAttendanceReportModelCopyWithImpl<
        $Res,
        DepartmentAttendanceReportModel
      >;
  @useResult
  $Res call({
    int departmentId,
    String departmentName,
    int totalCourses,
    int totalStudents,
    int totalFaculty,
    double averageAttendancePercentage,
  });
}

/// @nodoc
class _$DepartmentAttendanceReportModelCopyWithImpl<
  $Res,
  $Val extends DepartmentAttendanceReportModel
>
    implements $DepartmentAttendanceReportModelCopyWith<$Res> {
  _$DepartmentAttendanceReportModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DepartmentAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? departmentId = null,
    Object? departmentName = null,
    Object? totalCourses = null,
    Object? totalStudents = null,
    Object? totalFaculty = null,
    Object? averageAttendancePercentage = null,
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
            totalCourses: null == totalCourses
                ? _value.totalCourses
                : totalCourses // ignore: cast_nullable_to_non_nullable
                      as int,
            totalStudents: null == totalStudents
                ? _value.totalStudents
                : totalStudents // ignore: cast_nullable_to_non_nullable
                      as int,
            totalFaculty: null == totalFaculty
                ? _value.totalFaculty
                : totalFaculty // ignore: cast_nullable_to_non_nullable
                      as int,
            averageAttendancePercentage: null == averageAttendancePercentage
                ? _value.averageAttendancePercentage
                : averageAttendancePercentage // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DepartmentAttendanceReportModelImplCopyWith<$Res>
    implements $DepartmentAttendanceReportModelCopyWith<$Res> {
  factory _$$DepartmentAttendanceReportModelImplCopyWith(
    _$DepartmentAttendanceReportModelImpl value,
    $Res Function(_$DepartmentAttendanceReportModelImpl) then,
  ) = __$$DepartmentAttendanceReportModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int departmentId,
    String departmentName,
    int totalCourses,
    int totalStudents,
    int totalFaculty,
    double averageAttendancePercentage,
  });
}

/// @nodoc
class __$$DepartmentAttendanceReportModelImplCopyWithImpl<$Res>
    extends
        _$DepartmentAttendanceReportModelCopyWithImpl<
          $Res,
          _$DepartmentAttendanceReportModelImpl
        >
    implements _$$DepartmentAttendanceReportModelImplCopyWith<$Res> {
  __$$DepartmentAttendanceReportModelImplCopyWithImpl(
    _$DepartmentAttendanceReportModelImpl _value,
    $Res Function(_$DepartmentAttendanceReportModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DepartmentAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? departmentId = null,
    Object? departmentName = null,
    Object? totalCourses = null,
    Object? totalStudents = null,
    Object? totalFaculty = null,
    Object? averageAttendancePercentage = null,
  }) {
    return _then(
      _$DepartmentAttendanceReportModelImpl(
        departmentId: null == departmentId
            ? _value.departmentId
            : departmentId // ignore: cast_nullable_to_non_nullable
                  as int,
        departmentName: null == departmentName
            ? _value.departmentName
            : departmentName // ignore: cast_nullable_to_non_nullable
                  as String,
        totalCourses: null == totalCourses
            ? _value.totalCourses
            : totalCourses // ignore: cast_nullable_to_non_nullable
                  as int,
        totalStudents: null == totalStudents
            ? _value.totalStudents
            : totalStudents // ignore: cast_nullable_to_non_nullable
                  as int,
        totalFaculty: null == totalFaculty
            ? _value.totalFaculty
            : totalFaculty // ignore: cast_nullable_to_non_nullable
                  as int,
        averageAttendancePercentage: null == averageAttendancePercentage
            ? _value.averageAttendancePercentage
            : averageAttendancePercentage // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DepartmentAttendanceReportModelImpl
    implements _DepartmentAttendanceReportModel {
  const _$DepartmentAttendanceReportModelImpl({
    required this.departmentId,
    required this.departmentName,
    required this.totalCourses,
    required this.totalStudents,
    required this.totalFaculty,
    required this.averageAttendancePercentage,
  });

  factory _$DepartmentAttendanceReportModelImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$DepartmentAttendanceReportModelImplFromJson(json);

  @override
  final int departmentId;
  @override
  final String departmentName;
  @override
  final int totalCourses;
  @override
  final int totalStudents;
  @override
  final int totalFaculty;
  @override
  final double averageAttendancePercentage;

  @override
  String toString() {
    return 'DepartmentAttendanceReportModel(departmentId: $departmentId, departmentName: $departmentName, totalCourses: $totalCourses, totalStudents: $totalStudents, totalFaculty: $totalFaculty, averageAttendancePercentage: $averageAttendancePercentage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DepartmentAttendanceReportModelImpl &&
            (identical(other.departmentId, departmentId) ||
                other.departmentId == departmentId) &&
            (identical(other.departmentName, departmentName) ||
                other.departmentName == departmentName) &&
            (identical(other.totalCourses, totalCourses) ||
                other.totalCourses == totalCourses) &&
            (identical(other.totalStudents, totalStudents) ||
                other.totalStudents == totalStudents) &&
            (identical(other.totalFaculty, totalFaculty) ||
                other.totalFaculty == totalFaculty) &&
            (identical(
                  other.averageAttendancePercentage,
                  averageAttendancePercentage,
                ) ||
                other.averageAttendancePercentage ==
                    averageAttendancePercentage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    departmentId,
    departmentName,
    totalCourses,
    totalStudents,
    totalFaculty,
    averageAttendancePercentage,
  );

  /// Create a copy of DepartmentAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DepartmentAttendanceReportModelImplCopyWith<
    _$DepartmentAttendanceReportModelImpl
  >
  get copyWith =>
      __$$DepartmentAttendanceReportModelImplCopyWithImpl<
        _$DepartmentAttendanceReportModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DepartmentAttendanceReportModelImplToJson(this);
  }
}

abstract class _DepartmentAttendanceReportModel
    implements DepartmentAttendanceReportModel {
  const factory _DepartmentAttendanceReportModel({
    required final int departmentId,
    required final String departmentName,
    required final int totalCourses,
    required final int totalStudents,
    required final int totalFaculty,
    required final double averageAttendancePercentage,
  }) = _$DepartmentAttendanceReportModelImpl;

  factory _DepartmentAttendanceReportModel.fromJson(Map<String, dynamic> json) =
      _$DepartmentAttendanceReportModelImpl.fromJson;

  @override
  int get departmentId;
  @override
  String get departmentName;
  @override
  int get totalCourses;
  @override
  int get totalStudents;
  @override
  int get totalFaculty;
  @override
  double get averageAttendancePercentage;

  /// Create a copy of DepartmentAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DepartmentAttendanceReportModelImplCopyWith<
    _$DepartmentAttendanceReportModelImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

AcademicYearAttendanceReportModel _$AcademicYearAttendanceReportModelFromJson(
  Map<String, dynamic> json,
) {
  return _AcademicYearAttendanceReportModel.fromJson(json);
}

/// @nodoc
mixin _$AcademicYearAttendanceReportModel {
  int get academicYearId => throw _privateConstructorUsedError;
  String get academicYearName => throw _privateConstructorUsedError;
  int get totalSessions => throw _privateConstructorUsedError;
  int get totalStudents => throw _privateConstructorUsedError;
  double get averageAttendancePercentage => throw _privateConstructorUsedError;

  /// Serializes this AcademicYearAttendanceReportModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AcademicYearAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AcademicYearAttendanceReportModelCopyWith<AcademicYearAttendanceReportModel>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AcademicYearAttendanceReportModelCopyWith<$Res> {
  factory $AcademicYearAttendanceReportModelCopyWith(
    AcademicYearAttendanceReportModel value,
    $Res Function(AcademicYearAttendanceReportModel) then,
  ) =
      _$AcademicYearAttendanceReportModelCopyWithImpl<
        $Res,
        AcademicYearAttendanceReportModel
      >;
  @useResult
  $Res call({
    int academicYearId,
    String academicYearName,
    int totalSessions,
    int totalStudents,
    double averageAttendancePercentage,
  });
}

/// @nodoc
class _$AcademicYearAttendanceReportModelCopyWithImpl<
  $Res,
  $Val extends AcademicYearAttendanceReportModel
>
    implements $AcademicYearAttendanceReportModelCopyWith<$Res> {
  _$AcademicYearAttendanceReportModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AcademicYearAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? academicYearId = null,
    Object? academicYearName = null,
    Object? totalSessions = null,
    Object? totalStudents = null,
    Object? averageAttendancePercentage = null,
  }) {
    return _then(
      _value.copyWith(
            academicYearId: null == academicYearId
                ? _value.academicYearId
                : academicYearId // ignore: cast_nullable_to_non_nullable
                      as int,
            academicYearName: null == academicYearName
                ? _value.academicYearName
                : academicYearName // ignore: cast_nullable_to_non_nullable
                      as String,
            totalSessions: null == totalSessions
                ? _value.totalSessions
                : totalSessions // ignore: cast_nullable_to_non_nullable
                      as int,
            totalStudents: null == totalStudents
                ? _value.totalStudents
                : totalStudents // ignore: cast_nullable_to_non_nullable
                      as int,
            averageAttendancePercentage: null == averageAttendancePercentage
                ? _value.averageAttendancePercentage
                : averageAttendancePercentage // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AcademicYearAttendanceReportModelImplCopyWith<$Res>
    implements $AcademicYearAttendanceReportModelCopyWith<$Res> {
  factory _$$AcademicYearAttendanceReportModelImplCopyWith(
    _$AcademicYearAttendanceReportModelImpl value,
    $Res Function(_$AcademicYearAttendanceReportModelImpl) then,
  ) = __$$AcademicYearAttendanceReportModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int academicYearId,
    String academicYearName,
    int totalSessions,
    int totalStudents,
    double averageAttendancePercentage,
  });
}

/// @nodoc
class __$$AcademicYearAttendanceReportModelImplCopyWithImpl<$Res>
    extends
        _$AcademicYearAttendanceReportModelCopyWithImpl<
          $Res,
          _$AcademicYearAttendanceReportModelImpl
        >
    implements _$$AcademicYearAttendanceReportModelImplCopyWith<$Res> {
  __$$AcademicYearAttendanceReportModelImplCopyWithImpl(
    _$AcademicYearAttendanceReportModelImpl _value,
    $Res Function(_$AcademicYearAttendanceReportModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AcademicYearAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? academicYearId = null,
    Object? academicYearName = null,
    Object? totalSessions = null,
    Object? totalStudents = null,
    Object? averageAttendancePercentage = null,
  }) {
    return _then(
      _$AcademicYearAttendanceReportModelImpl(
        academicYearId: null == academicYearId
            ? _value.academicYearId
            : academicYearId // ignore: cast_nullable_to_non_nullable
                  as int,
        academicYearName: null == academicYearName
            ? _value.academicYearName
            : academicYearName // ignore: cast_nullable_to_non_nullable
                  as String,
        totalSessions: null == totalSessions
            ? _value.totalSessions
            : totalSessions // ignore: cast_nullable_to_non_nullable
                  as int,
        totalStudents: null == totalStudents
            ? _value.totalStudents
            : totalStudents // ignore: cast_nullable_to_non_nullable
                  as int,
        averageAttendancePercentage: null == averageAttendancePercentage
            ? _value.averageAttendancePercentage
            : averageAttendancePercentage // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AcademicYearAttendanceReportModelImpl
    implements _AcademicYearAttendanceReportModel {
  const _$AcademicYearAttendanceReportModelImpl({
    required this.academicYearId,
    required this.academicYearName,
    required this.totalSessions,
    required this.totalStudents,
    required this.averageAttendancePercentage,
  });

  factory _$AcademicYearAttendanceReportModelImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$AcademicYearAttendanceReportModelImplFromJson(json);

  @override
  final int academicYearId;
  @override
  final String academicYearName;
  @override
  final int totalSessions;
  @override
  final int totalStudents;
  @override
  final double averageAttendancePercentage;

  @override
  String toString() {
    return 'AcademicYearAttendanceReportModel(academicYearId: $academicYearId, academicYearName: $academicYearName, totalSessions: $totalSessions, totalStudents: $totalStudents, averageAttendancePercentage: $averageAttendancePercentage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AcademicYearAttendanceReportModelImpl &&
            (identical(other.academicYearId, academicYearId) ||
                other.academicYearId == academicYearId) &&
            (identical(other.academicYearName, academicYearName) ||
                other.academicYearName == academicYearName) &&
            (identical(other.totalSessions, totalSessions) ||
                other.totalSessions == totalSessions) &&
            (identical(other.totalStudents, totalStudents) ||
                other.totalStudents == totalStudents) &&
            (identical(
                  other.averageAttendancePercentage,
                  averageAttendancePercentage,
                ) ||
                other.averageAttendancePercentage ==
                    averageAttendancePercentage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    academicYearId,
    academicYearName,
    totalSessions,
    totalStudents,
    averageAttendancePercentage,
  );

  /// Create a copy of AcademicYearAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AcademicYearAttendanceReportModelImplCopyWith<
    _$AcademicYearAttendanceReportModelImpl
  >
  get copyWith =>
      __$$AcademicYearAttendanceReportModelImplCopyWithImpl<
        _$AcademicYearAttendanceReportModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AcademicYearAttendanceReportModelImplToJson(this);
  }
}

abstract class _AcademicYearAttendanceReportModel
    implements AcademicYearAttendanceReportModel {
  const factory _AcademicYearAttendanceReportModel({
    required final int academicYearId,
    required final String academicYearName,
    required final int totalSessions,
    required final int totalStudents,
    required final double averageAttendancePercentage,
  }) = _$AcademicYearAttendanceReportModelImpl;

  factory _AcademicYearAttendanceReportModel.fromJson(
    Map<String, dynamic> json,
  ) = _$AcademicYearAttendanceReportModelImpl.fromJson;

  @override
  int get academicYearId;
  @override
  String get academicYearName;
  @override
  int get totalSessions;
  @override
  int get totalStudents;
  @override
  double get averageAttendancePercentage;

  /// Create a copy of AcademicYearAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AcademicYearAttendanceReportModelImplCopyWith<
    _$AcademicYearAttendanceReportModelImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

DateRangeAttendanceReportModel _$DateRangeAttendanceReportModelFromJson(
  Map<String, dynamic> json,
) {
  return _DateRangeAttendanceReportModel.fromJson(json);
}

/// @nodoc
mixin _$DateRangeAttendanceReportModel {
  String get startDate => throw _privateConstructorUsedError;
  String get endDate => throw _privateConstructorUsedError;
  int get totalSessions => throw _privateConstructorUsedError;
  int get totalStudents => throw _privateConstructorUsedError;
  double get averageAttendancePercentage => throw _privateConstructorUsedError;

  /// Serializes this DateRangeAttendanceReportModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DateRangeAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DateRangeAttendanceReportModelCopyWith<DateRangeAttendanceReportModel>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DateRangeAttendanceReportModelCopyWith<$Res> {
  factory $DateRangeAttendanceReportModelCopyWith(
    DateRangeAttendanceReportModel value,
    $Res Function(DateRangeAttendanceReportModel) then,
  ) =
      _$DateRangeAttendanceReportModelCopyWithImpl<
        $Res,
        DateRangeAttendanceReportModel
      >;
  @useResult
  $Res call({
    String startDate,
    String endDate,
    int totalSessions,
    int totalStudents,
    double averageAttendancePercentage,
  });
}

/// @nodoc
class _$DateRangeAttendanceReportModelCopyWithImpl<
  $Res,
  $Val extends DateRangeAttendanceReportModel
>
    implements $DateRangeAttendanceReportModelCopyWith<$Res> {
  _$DateRangeAttendanceReportModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DateRangeAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? startDate = null,
    Object? endDate = null,
    Object? totalSessions = null,
    Object? totalStudents = null,
    Object? averageAttendancePercentage = null,
  }) {
    return _then(
      _value.copyWith(
            startDate: null == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as String,
            endDate: null == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                      as String,
            totalSessions: null == totalSessions
                ? _value.totalSessions
                : totalSessions // ignore: cast_nullable_to_non_nullable
                      as int,
            totalStudents: null == totalStudents
                ? _value.totalStudents
                : totalStudents // ignore: cast_nullable_to_non_nullable
                      as int,
            averageAttendancePercentage: null == averageAttendancePercentage
                ? _value.averageAttendancePercentage
                : averageAttendancePercentage // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DateRangeAttendanceReportModelImplCopyWith<$Res>
    implements $DateRangeAttendanceReportModelCopyWith<$Res> {
  factory _$$DateRangeAttendanceReportModelImplCopyWith(
    _$DateRangeAttendanceReportModelImpl value,
    $Res Function(_$DateRangeAttendanceReportModelImpl) then,
  ) = __$$DateRangeAttendanceReportModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String startDate,
    String endDate,
    int totalSessions,
    int totalStudents,
    double averageAttendancePercentage,
  });
}

/// @nodoc
class __$$DateRangeAttendanceReportModelImplCopyWithImpl<$Res>
    extends
        _$DateRangeAttendanceReportModelCopyWithImpl<
          $Res,
          _$DateRangeAttendanceReportModelImpl
        >
    implements _$$DateRangeAttendanceReportModelImplCopyWith<$Res> {
  __$$DateRangeAttendanceReportModelImplCopyWithImpl(
    _$DateRangeAttendanceReportModelImpl _value,
    $Res Function(_$DateRangeAttendanceReportModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DateRangeAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? startDate = null,
    Object? endDate = null,
    Object? totalSessions = null,
    Object? totalStudents = null,
    Object? averageAttendancePercentage = null,
  }) {
    return _then(
      _$DateRangeAttendanceReportModelImpl(
        startDate: null == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as String,
        endDate: null == endDate
            ? _value.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as String,
        totalSessions: null == totalSessions
            ? _value.totalSessions
            : totalSessions // ignore: cast_nullable_to_non_nullable
                  as int,
        totalStudents: null == totalStudents
            ? _value.totalStudents
            : totalStudents // ignore: cast_nullable_to_non_nullable
                  as int,
        averageAttendancePercentage: null == averageAttendancePercentage
            ? _value.averageAttendancePercentage
            : averageAttendancePercentage // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DateRangeAttendanceReportModelImpl
    implements _DateRangeAttendanceReportModel {
  const _$DateRangeAttendanceReportModelImpl({
    required this.startDate,
    required this.endDate,
    required this.totalSessions,
    required this.totalStudents,
    required this.averageAttendancePercentage,
  });

  factory _$DateRangeAttendanceReportModelImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$DateRangeAttendanceReportModelImplFromJson(json);

  @override
  final String startDate;
  @override
  final String endDate;
  @override
  final int totalSessions;
  @override
  final int totalStudents;
  @override
  final double averageAttendancePercentage;

  @override
  String toString() {
    return 'DateRangeAttendanceReportModel(startDate: $startDate, endDate: $endDate, totalSessions: $totalSessions, totalStudents: $totalStudents, averageAttendancePercentage: $averageAttendancePercentage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DateRangeAttendanceReportModelImpl &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.totalSessions, totalSessions) ||
                other.totalSessions == totalSessions) &&
            (identical(other.totalStudents, totalStudents) ||
                other.totalStudents == totalStudents) &&
            (identical(
                  other.averageAttendancePercentage,
                  averageAttendancePercentage,
                ) ||
                other.averageAttendancePercentage ==
                    averageAttendancePercentage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    startDate,
    endDate,
    totalSessions,
    totalStudents,
    averageAttendancePercentage,
  );

  /// Create a copy of DateRangeAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DateRangeAttendanceReportModelImplCopyWith<
    _$DateRangeAttendanceReportModelImpl
  >
  get copyWith =>
      __$$DateRangeAttendanceReportModelImplCopyWithImpl<
        _$DateRangeAttendanceReportModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DateRangeAttendanceReportModelImplToJson(this);
  }
}

abstract class _DateRangeAttendanceReportModel
    implements DateRangeAttendanceReportModel {
  const factory _DateRangeAttendanceReportModel({
    required final String startDate,
    required final String endDate,
    required final int totalSessions,
    required final int totalStudents,
    required final double averageAttendancePercentage,
  }) = _$DateRangeAttendanceReportModelImpl;

  factory _DateRangeAttendanceReportModel.fromJson(Map<String, dynamic> json) =
      _$DateRangeAttendanceReportModelImpl.fromJson;

  @override
  String get startDate;
  @override
  String get endDate;
  @override
  int get totalSessions;
  @override
  int get totalStudents;
  @override
  double get averageAttendancePercentage;

  /// Create a copy of DateRangeAttendanceReportModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DateRangeAttendanceReportModelImplCopyWith<
    _$DateRangeAttendanceReportModelImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

AttendanceSummaryModel _$AttendanceSummaryModelFromJson(
  Map<String, dynamic> json,
) {
  return _AttendanceSummaryModel.fromJson(json);
}

/// @nodoc
mixin _$AttendanceSummaryModel {
  int get totalStudents => throw _privateConstructorUsedError;
  int get presentStudents => throw _privateConstructorUsedError;
  int get absentStudents => throw _privateConstructorUsedError;
  int get excusedStudents => throw _privateConstructorUsedError;
  double get attendancePercentage => throw _privateConstructorUsedError;
  String get sessionStatus => throw _privateConstructorUsedError;

  /// Serializes this AttendanceSummaryModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AttendanceSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AttendanceSummaryModelCopyWith<AttendanceSummaryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AttendanceSummaryModelCopyWith<$Res> {
  factory $AttendanceSummaryModelCopyWith(
    AttendanceSummaryModel value,
    $Res Function(AttendanceSummaryModel) then,
  ) = _$AttendanceSummaryModelCopyWithImpl<$Res, AttendanceSummaryModel>;
  @useResult
  $Res call({
    int totalStudents,
    int presentStudents,
    int absentStudents,
    int excusedStudents,
    double attendancePercentage,
    String sessionStatus,
  });
}

/// @nodoc
class _$AttendanceSummaryModelCopyWithImpl<
  $Res,
  $Val extends AttendanceSummaryModel
>
    implements $AttendanceSummaryModelCopyWith<$Res> {
  _$AttendanceSummaryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AttendanceSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalStudents = null,
    Object? presentStudents = null,
    Object? absentStudents = null,
    Object? excusedStudents = null,
    Object? attendancePercentage = null,
    Object? sessionStatus = null,
  }) {
    return _then(
      _value.copyWith(
            totalStudents: null == totalStudents
                ? _value.totalStudents
                : totalStudents // ignore: cast_nullable_to_non_nullable
                      as int,
            presentStudents: null == presentStudents
                ? _value.presentStudents
                : presentStudents // ignore: cast_nullable_to_non_nullable
                      as int,
            absentStudents: null == absentStudents
                ? _value.absentStudents
                : absentStudents // ignore: cast_nullable_to_non_nullable
                      as int,
            excusedStudents: null == excusedStudents
                ? _value.excusedStudents
                : excusedStudents // ignore: cast_nullable_to_non_nullable
                      as int,
            attendancePercentage: null == attendancePercentage
                ? _value.attendancePercentage
                : attendancePercentage // ignore: cast_nullable_to_non_nullable
                      as double,
            sessionStatus: null == sessionStatus
                ? _value.sessionStatus
                : sessionStatus // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AttendanceSummaryModelImplCopyWith<$Res>
    implements $AttendanceSummaryModelCopyWith<$Res> {
  factory _$$AttendanceSummaryModelImplCopyWith(
    _$AttendanceSummaryModelImpl value,
    $Res Function(_$AttendanceSummaryModelImpl) then,
  ) = __$$AttendanceSummaryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int totalStudents,
    int presentStudents,
    int absentStudents,
    int excusedStudents,
    double attendancePercentage,
    String sessionStatus,
  });
}

/// @nodoc
class __$$AttendanceSummaryModelImplCopyWithImpl<$Res>
    extends
        _$AttendanceSummaryModelCopyWithImpl<$Res, _$AttendanceSummaryModelImpl>
    implements _$$AttendanceSummaryModelImplCopyWith<$Res> {
  __$$AttendanceSummaryModelImplCopyWithImpl(
    _$AttendanceSummaryModelImpl _value,
    $Res Function(_$AttendanceSummaryModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AttendanceSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalStudents = null,
    Object? presentStudents = null,
    Object? absentStudents = null,
    Object? excusedStudents = null,
    Object? attendancePercentage = null,
    Object? sessionStatus = null,
  }) {
    return _then(
      _$AttendanceSummaryModelImpl(
        totalStudents: null == totalStudents
            ? _value.totalStudents
            : totalStudents // ignore: cast_nullable_to_non_nullable
                  as int,
        presentStudents: null == presentStudents
            ? _value.presentStudents
            : presentStudents // ignore: cast_nullable_to_non_nullable
                  as int,
        absentStudents: null == absentStudents
            ? _value.absentStudents
            : absentStudents // ignore: cast_nullable_to_non_nullable
                  as int,
        excusedStudents: null == excusedStudents
            ? _value.excusedStudents
            : excusedStudents // ignore: cast_nullable_to_non_nullable
                  as int,
        attendancePercentage: null == attendancePercentage
            ? _value.attendancePercentage
            : attendancePercentage // ignore: cast_nullable_to_non_nullable
                  as double,
        sessionStatus: null == sessionStatus
            ? _value.sessionStatus
            : sessionStatus // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AttendanceSummaryModelImpl implements _AttendanceSummaryModel {
  const _$AttendanceSummaryModelImpl({
    required this.totalStudents,
    required this.presentStudents,
    required this.absentStudents,
    required this.excusedStudents,
    required this.attendancePercentage,
    required this.sessionStatus,
  });

  factory _$AttendanceSummaryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AttendanceSummaryModelImplFromJson(json);

  @override
  final int totalStudents;
  @override
  final int presentStudents;
  @override
  final int absentStudents;
  @override
  final int excusedStudents;
  @override
  final double attendancePercentage;
  @override
  final String sessionStatus;

  @override
  String toString() {
    return 'AttendanceSummaryModel(totalStudents: $totalStudents, presentStudents: $presentStudents, absentStudents: $absentStudents, excusedStudents: $excusedStudents, attendancePercentage: $attendancePercentage, sessionStatus: $sessionStatus)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AttendanceSummaryModelImpl &&
            (identical(other.totalStudents, totalStudents) ||
                other.totalStudents == totalStudents) &&
            (identical(other.presentStudents, presentStudents) ||
                other.presentStudents == presentStudents) &&
            (identical(other.absentStudents, absentStudents) ||
                other.absentStudents == absentStudents) &&
            (identical(other.excusedStudents, excusedStudents) ||
                other.excusedStudents == excusedStudents) &&
            (identical(other.attendancePercentage, attendancePercentage) ||
                other.attendancePercentage == attendancePercentage) &&
            (identical(other.sessionStatus, sessionStatus) ||
                other.sessionStatus == sessionStatus));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    totalStudents,
    presentStudents,
    absentStudents,
    excusedStudents,
    attendancePercentage,
    sessionStatus,
  );

  /// Create a copy of AttendanceSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AttendanceSummaryModelImplCopyWith<_$AttendanceSummaryModelImpl>
  get copyWith =>
      __$$AttendanceSummaryModelImplCopyWithImpl<_$AttendanceSummaryModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AttendanceSummaryModelImplToJson(this);
  }
}

abstract class _AttendanceSummaryModel implements AttendanceSummaryModel {
  const factory _AttendanceSummaryModel({
    required final int totalStudents,
    required final int presentStudents,
    required final int absentStudents,
    required final int excusedStudents,
    required final double attendancePercentage,
    required final String sessionStatus,
  }) = _$AttendanceSummaryModelImpl;

  factory _AttendanceSummaryModel.fromJson(Map<String, dynamic> json) =
      _$AttendanceSummaryModelImpl.fromJson;

  @override
  int get totalStudents;
  @override
  int get presentStudents;
  @override
  int get absentStudents;
  @override
  int get excusedStudents;
  @override
  double get attendancePercentage;
  @override
  String get sessionStatus;

  /// Create a copy of AttendanceSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AttendanceSummaryModelImplCopyWith<_$AttendanceSummaryModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

AttendanceSessionResponseModel _$AttendanceSessionResponseModelFromJson(
  Map<String, dynamic> json,
) {
  return _AttendanceSessionResponseModel.fromJson(json);
}

/// @nodoc
mixin _$AttendanceSessionResponseModel {
  int get sessionId => throw _privateConstructorUsedError;
  int get allocationId => throw _privateConstructorUsedError;
  String get subjectCode => throw _privateConstructorUsedError;
  String get subjectName => throw _privateConstructorUsedError;
  String get facultyName => throw _privateConstructorUsedError;
  String get sessionDate => throw _privateConstructorUsedError;
  String get startTime => throw _privateConstructorUsedError;
  String get endTime => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;

  /// Serializes this AttendanceSessionResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AttendanceSessionResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AttendanceSessionResponseModelCopyWith<AttendanceSessionResponseModel>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AttendanceSessionResponseModelCopyWith<$Res> {
  factory $AttendanceSessionResponseModelCopyWith(
    AttendanceSessionResponseModel value,
    $Res Function(AttendanceSessionResponseModel) then,
  ) =
      _$AttendanceSessionResponseModelCopyWithImpl<
        $Res,
        AttendanceSessionResponseModel
      >;
  @useResult
  $Res call({
    int sessionId,
    int allocationId,
    String subjectCode,
    String subjectName,
    String facultyName,
    String sessionDate,
    String startTime,
    String endTime,
    String status,
  });
}

/// @nodoc
class _$AttendanceSessionResponseModelCopyWithImpl<
  $Res,
  $Val extends AttendanceSessionResponseModel
>
    implements $AttendanceSessionResponseModelCopyWith<$Res> {
  _$AttendanceSessionResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AttendanceSessionResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? allocationId = null,
    Object? subjectCode = null,
    Object? subjectName = null,
    Object? facultyName = null,
    Object? sessionDate = null,
    Object? startTime = null,
    Object? endTime = null,
    Object? status = null,
  }) {
    return _then(
      _value.copyWith(
            sessionId: null == sessionId
                ? _value.sessionId
                : sessionId // ignore: cast_nullable_to_non_nullable
                      as int,
            allocationId: null == allocationId
                ? _value.allocationId
                : allocationId // ignore: cast_nullable_to_non_nullable
                      as int,
            subjectCode: null == subjectCode
                ? _value.subjectCode
                : subjectCode // ignore: cast_nullable_to_non_nullable
                      as String,
            subjectName: null == subjectName
                ? _value.subjectName
                : subjectName // ignore: cast_nullable_to_non_nullable
                      as String,
            facultyName: null == facultyName
                ? _value.facultyName
                : facultyName // ignore: cast_nullable_to_non_nullable
                      as String,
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
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AttendanceSessionResponseModelImplCopyWith<$Res>
    implements $AttendanceSessionResponseModelCopyWith<$Res> {
  factory _$$AttendanceSessionResponseModelImplCopyWith(
    _$AttendanceSessionResponseModelImpl value,
    $Res Function(_$AttendanceSessionResponseModelImpl) then,
  ) = __$$AttendanceSessionResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int sessionId,
    int allocationId,
    String subjectCode,
    String subjectName,
    String facultyName,
    String sessionDate,
    String startTime,
    String endTime,
    String status,
  });
}

/// @nodoc
class __$$AttendanceSessionResponseModelImplCopyWithImpl<$Res>
    extends
        _$AttendanceSessionResponseModelCopyWithImpl<
          $Res,
          _$AttendanceSessionResponseModelImpl
        >
    implements _$$AttendanceSessionResponseModelImplCopyWith<$Res> {
  __$$AttendanceSessionResponseModelImplCopyWithImpl(
    _$AttendanceSessionResponseModelImpl _value,
    $Res Function(_$AttendanceSessionResponseModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AttendanceSessionResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? allocationId = null,
    Object? subjectCode = null,
    Object? subjectName = null,
    Object? facultyName = null,
    Object? sessionDate = null,
    Object? startTime = null,
    Object? endTime = null,
    Object? status = null,
  }) {
    return _then(
      _$AttendanceSessionResponseModelImpl(
        sessionId: null == sessionId
            ? _value.sessionId
            : sessionId // ignore: cast_nullable_to_non_nullable
                  as int,
        allocationId: null == allocationId
            ? _value.allocationId
            : allocationId // ignore: cast_nullable_to_non_nullable
                  as int,
        subjectCode: null == subjectCode
            ? _value.subjectCode
            : subjectCode // ignore: cast_nullable_to_non_nullable
                  as String,
        subjectName: null == subjectName
            ? _value.subjectName
            : subjectName // ignore: cast_nullable_to_non_nullable
                  as String,
        facultyName: null == facultyName
            ? _value.facultyName
            : facultyName // ignore: cast_nullable_to_non_nullable
                  as String,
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
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AttendanceSessionResponseModelImpl
    implements _AttendanceSessionResponseModel {
  const _$AttendanceSessionResponseModelImpl({
    required this.sessionId,
    required this.allocationId,
    required this.subjectCode,
    required this.subjectName,
    required this.facultyName,
    required this.sessionDate,
    required this.startTime,
    required this.endTime,
    required this.status,
  });

  factory _$AttendanceSessionResponseModelImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$AttendanceSessionResponseModelImplFromJson(json);

  @override
  final int sessionId;
  @override
  final int allocationId;
  @override
  final String subjectCode;
  @override
  final String subjectName;
  @override
  final String facultyName;
  @override
  final String sessionDate;
  @override
  final String startTime;
  @override
  final String endTime;
  @override
  final String status;

  @override
  String toString() {
    return 'AttendanceSessionResponseModel(sessionId: $sessionId, allocationId: $allocationId, subjectCode: $subjectCode, subjectName: $subjectName, facultyName: $facultyName, sessionDate: $sessionDate, startTime: $startTime, endTime: $endTime, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AttendanceSessionResponseModelImpl &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            (identical(other.allocationId, allocationId) ||
                other.allocationId == allocationId) &&
            (identical(other.subjectCode, subjectCode) ||
                other.subjectCode == subjectCode) &&
            (identical(other.subjectName, subjectName) ||
                other.subjectName == subjectName) &&
            (identical(other.facultyName, facultyName) ||
                other.facultyName == facultyName) &&
            (identical(other.sessionDate, sessionDate) ||
                other.sessionDate == sessionDate) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    sessionId,
    allocationId,
    subjectCode,
    subjectName,
    facultyName,
    sessionDate,
    startTime,
    endTime,
    status,
  );

  /// Create a copy of AttendanceSessionResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AttendanceSessionResponseModelImplCopyWith<
    _$AttendanceSessionResponseModelImpl
  >
  get copyWith =>
      __$$AttendanceSessionResponseModelImplCopyWithImpl<
        _$AttendanceSessionResponseModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AttendanceSessionResponseModelImplToJson(this);
  }
}

abstract class _AttendanceSessionResponseModel
    implements AttendanceSessionResponseModel {
  const factory _AttendanceSessionResponseModel({
    required final int sessionId,
    required final int allocationId,
    required final String subjectCode,
    required final String subjectName,
    required final String facultyName,
    required final String sessionDate,
    required final String startTime,
    required final String endTime,
    required final String status,
  }) = _$AttendanceSessionResponseModelImpl;

  factory _AttendanceSessionResponseModel.fromJson(Map<String, dynamic> json) =
      _$AttendanceSessionResponseModelImpl.fromJson;

  @override
  int get sessionId;
  @override
  int get allocationId;
  @override
  String get subjectCode;
  @override
  String get subjectName;
  @override
  String get facultyName;
  @override
  String get sessionDate;
  @override
  String get startTime;
  @override
  String get endTime;
  @override
  String get status;

  /// Create a copy of AttendanceSessionResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AttendanceSessionResponseModelImplCopyWith<
    _$AttendanceSessionResponseModelImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}
