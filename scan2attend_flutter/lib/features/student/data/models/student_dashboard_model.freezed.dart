// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_dashboard_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

StudentInfoModel _$StudentInfoModelFromJson(Map<String, dynamic> json) {
  return _StudentInfoModel.fromJson(json);
}

/// @nodoc
mixin _$StudentInfoModel {
  int get studentId => throw _privateConstructorUsedError;
  String get studentName => throw _privateConstructorUsedError;
  String get registerNumber => throw _privateConstructorUsedError;
  String get department => throw _privateConstructorUsedError;
  String get course => throw _privateConstructorUsedError;
  String get semester => throw _privateConstructorUsedError;
  String get section => throw _privateConstructorUsedError;
  String? get profilePhoto => throw _privateConstructorUsedError;

  /// Serializes this StudentInfoModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StudentInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StudentInfoModelCopyWith<StudentInfoModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StudentInfoModelCopyWith<$Res> {
  factory $StudentInfoModelCopyWith(
    StudentInfoModel value,
    $Res Function(StudentInfoModel) then,
  ) = _$StudentInfoModelCopyWithImpl<$Res, StudentInfoModel>;
  @useResult
  $Res call({
    int studentId,
    String studentName,
    String registerNumber,
    String department,
    String course,
    String semester,
    String section,
    String? profilePhoto,
  });
}

/// @nodoc
class _$StudentInfoModelCopyWithImpl<$Res, $Val extends StudentInfoModel>
    implements $StudentInfoModelCopyWith<$Res> {
  _$StudentInfoModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StudentInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? studentId = null,
    Object? studentName = null,
    Object? registerNumber = null,
    Object? department = null,
    Object? course = null,
    Object? semester = null,
    Object? section = null,
    Object? profilePhoto = freezed,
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
            department: null == department
                ? _value.department
                : department // ignore: cast_nullable_to_non_nullable
                      as String,
            course: null == course
                ? _value.course
                : course // ignore: cast_nullable_to_non_nullable
                      as String,
            semester: null == semester
                ? _value.semester
                : semester // ignore: cast_nullable_to_non_nullable
                      as String,
            section: null == section
                ? _value.section
                : section // ignore: cast_nullable_to_non_nullable
                      as String,
            profilePhoto: freezed == profilePhoto
                ? _value.profilePhoto
                : profilePhoto // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StudentInfoModelImplCopyWith<$Res>
    implements $StudentInfoModelCopyWith<$Res> {
  factory _$$StudentInfoModelImplCopyWith(
    _$StudentInfoModelImpl value,
    $Res Function(_$StudentInfoModelImpl) then,
  ) = __$$StudentInfoModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int studentId,
    String studentName,
    String registerNumber,
    String department,
    String course,
    String semester,
    String section,
    String? profilePhoto,
  });
}

/// @nodoc
class __$$StudentInfoModelImplCopyWithImpl<$Res>
    extends _$StudentInfoModelCopyWithImpl<$Res, _$StudentInfoModelImpl>
    implements _$$StudentInfoModelImplCopyWith<$Res> {
  __$$StudentInfoModelImplCopyWithImpl(
    _$StudentInfoModelImpl _value,
    $Res Function(_$StudentInfoModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StudentInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? studentId = null,
    Object? studentName = null,
    Object? registerNumber = null,
    Object? department = null,
    Object? course = null,
    Object? semester = null,
    Object? section = null,
    Object? profilePhoto = freezed,
  }) {
    return _then(
      _$StudentInfoModelImpl(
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
        department: null == department
            ? _value.department
            : department // ignore: cast_nullable_to_non_nullable
                  as String,
        course: null == course
            ? _value.course
            : course // ignore: cast_nullable_to_non_nullable
                  as String,
        semester: null == semester
            ? _value.semester
            : semester // ignore: cast_nullable_to_non_nullable
                  as String,
        section: null == section
            ? _value.section
            : section // ignore: cast_nullable_to_non_nullable
                  as String,
        profilePhoto: freezed == profilePhoto
            ? _value.profilePhoto
            : profilePhoto // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StudentInfoModelImpl implements _StudentInfoModel {
  const _$StudentInfoModelImpl({
    required this.studentId,
    required this.studentName,
    required this.registerNumber,
    required this.department,
    required this.course,
    required this.semester,
    required this.section,
    this.profilePhoto,
  });

  factory _$StudentInfoModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$StudentInfoModelImplFromJson(json);

  @override
  final int studentId;
  @override
  final String studentName;
  @override
  final String registerNumber;
  @override
  final String department;
  @override
  final String course;
  @override
  final String semester;
  @override
  final String section;
  @override
  final String? profilePhoto;

  @override
  String toString() {
    return 'StudentInfoModel(studentId: $studentId, studentName: $studentName, registerNumber: $registerNumber, department: $department, course: $course, semester: $semester, section: $section, profilePhoto: $profilePhoto)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StudentInfoModelImpl &&
            (identical(other.studentId, studentId) ||
                other.studentId == studentId) &&
            (identical(other.studentName, studentName) ||
                other.studentName == studentName) &&
            (identical(other.registerNumber, registerNumber) ||
                other.registerNumber == registerNumber) &&
            (identical(other.department, department) ||
                other.department == department) &&
            (identical(other.course, course) || other.course == course) &&
            (identical(other.semester, semester) ||
                other.semester == semester) &&
            (identical(other.section, section) || other.section == section) &&
            (identical(other.profilePhoto, profilePhoto) ||
                other.profilePhoto == profilePhoto));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    studentId,
    studentName,
    registerNumber,
    department,
    course,
    semester,
    section,
    profilePhoto,
  );

  /// Create a copy of StudentInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StudentInfoModelImplCopyWith<_$StudentInfoModelImpl> get copyWith =>
      __$$StudentInfoModelImplCopyWithImpl<_$StudentInfoModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$StudentInfoModelImplToJson(this);
  }
}

abstract class _StudentInfoModel implements StudentInfoModel {
  const factory _StudentInfoModel({
    required final int studentId,
    required final String studentName,
    required final String registerNumber,
    required final String department,
    required final String course,
    required final String semester,
    required final String section,
    final String? profilePhoto,
  }) = _$StudentInfoModelImpl;

  factory _StudentInfoModel.fromJson(Map<String, dynamic> json) =
      _$StudentInfoModelImpl.fromJson;

  @override
  int get studentId;
  @override
  String get studentName;
  @override
  String get registerNumber;
  @override
  String get department;
  @override
  String get course;
  @override
  String get semester;
  @override
  String get section;
  @override
  String? get profilePhoto;

  /// Create a copy of StudentInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StudentInfoModelImplCopyWith<_$StudentInfoModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AttendanceSummaryModel _$AttendanceSummaryModelFromJson(
  Map<String, dynamic> json,
) {
  return _AttendanceSummaryModel.fromJson(json);
}

/// @nodoc
mixin _$AttendanceSummaryModel {
  double get overallAttendancePercentage => throw _privateConstructorUsedError;
  int get presentCount => throw _privateConstructorUsedError;
  int get absentCount => throw _privateConstructorUsedError;
  int get lateCount => throw _privateConstructorUsedError;
  int get classesAttended => throw _privateConstructorUsedError;
  int get totalClasses => throw _privateConstructorUsedError;
  String get attendanceStatus => throw _privateConstructorUsedError;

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
    double overallAttendancePercentage,
    int presentCount,
    int absentCount,
    int lateCount,
    int classesAttended,
    int totalClasses,
    String attendanceStatus,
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
    Object? overallAttendancePercentage = null,
    Object? presentCount = null,
    Object? absentCount = null,
    Object? lateCount = null,
    Object? classesAttended = null,
    Object? totalClasses = null,
    Object? attendanceStatus = null,
  }) {
    return _then(
      _value.copyWith(
            overallAttendancePercentage: null == overallAttendancePercentage
                ? _value.overallAttendancePercentage
                : overallAttendancePercentage // ignore: cast_nullable_to_non_nullable
                      as double,
            presentCount: null == presentCount
                ? _value.presentCount
                : presentCount // ignore: cast_nullable_to_non_nullable
                      as int,
            absentCount: null == absentCount
                ? _value.absentCount
                : absentCount // ignore: cast_nullable_to_non_nullable
                      as int,
            lateCount: null == lateCount
                ? _value.lateCount
                : lateCount // ignore: cast_nullable_to_non_nullable
                      as int,
            classesAttended: null == classesAttended
                ? _value.classesAttended
                : classesAttended // ignore: cast_nullable_to_non_nullable
                      as int,
            totalClasses: null == totalClasses
                ? _value.totalClasses
                : totalClasses // ignore: cast_nullable_to_non_nullable
                      as int,
            attendanceStatus: null == attendanceStatus
                ? _value.attendanceStatus
                : attendanceStatus // ignore: cast_nullable_to_non_nullable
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
    double overallAttendancePercentage,
    int presentCount,
    int absentCount,
    int lateCount,
    int classesAttended,
    int totalClasses,
    String attendanceStatus,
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
    Object? overallAttendancePercentage = null,
    Object? presentCount = null,
    Object? absentCount = null,
    Object? lateCount = null,
    Object? classesAttended = null,
    Object? totalClasses = null,
    Object? attendanceStatus = null,
  }) {
    return _then(
      _$AttendanceSummaryModelImpl(
        overallAttendancePercentage: null == overallAttendancePercentage
            ? _value.overallAttendancePercentage
            : overallAttendancePercentage // ignore: cast_nullable_to_non_nullable
                  as double,
        presentCount: null == presentCount
            ? _value.presentCount
            : presentCount // ignore: cast_nullable_to_non_nullable
                  as int,
        absentCount: null == absentCount
            ? _value.absentCount
            : absentCount // ignore: cast_nullable_to_non_nullable
                  as int,
        lateCount: null == lateCount
            ? _value.lateCount
            : lateCount // ignore: cast_nullable_to_non_nullable
                  as int,
        classesAttended: null == classesAttended
            ? _value.classesAttended
            : classesAttended // ignore: cast_nullable_to_non_nullable
                  as int,
        totalClasses: null == totalClasses
            ? _value.totalClasses
            : totalClasses // ignore: cast_nullable_to_non_nullable
                  as int,
        attendanceStatus: null == attendanceStatus
            ? _value.attendanceStatus
            : attendanceStatus // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AttendanceSummaryModelImpl implements _AttendanceSummaryModel {
  const _$AttendanceSummaryModelImpl({
    required this.overallAttendancePercentage,
    required this.presentCount,
    required this.absentCount,
    required this.lateCount,
    required this.classesAttended,
    required this.totalClasses,
    required this.attendanceStatus,
  });

  factory _$AttendanceSummaryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AttendanceSummaryModelImplFromJson(json);

  @override
  final double overallAttendancePercentage;
  @override
  final int presentCount;
  @override
  final int absentCount;
  @override
  final int lateCount;
  @override
  final int classesAttended;
  @override
  final int totalClasses;
  @override
  final String attendanceStatus;

  @override
  String toString() {
    return 'AttendanceSummaryModel(overallAttendancePercentage: $overallAttendancePercentage, presentCount: $presentCount, absentCount: $absentCount, lateCount: $lateCount, classesAttended: $classesAttended, totalClasses: $totalClasses, attendanceStatus: $attendanceStatus)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AttendanceSummaryModelImpl &&
            (identical(
                  other.overallAttendancePercentage,
                  overallAttendancePercentage,
                ) ||
                other.overallAttendancePercentage ==
                    overallAttendancePercentage) &&
            (identical(other.presentCount, presentCount) ||
                other.presentCount == presentCount) &&
            (identical(other.absentCount, absentCount) ||
                other.absentCount == absentCount) &&
            (identical(other.lateCount, lateCount) ||
                other.lateCount == lateCount) &&
            (identical(other.classesAttended, classesAttended) ||
                other.classesAttended == classesAttended) &&
            (identical(other.totalClasses, totalClasses) ||
                other.totalClasses == totalClasses) &&
            (identical(other.attendanceStatus, attendanceStatus) ||
                other.attendanceStatus == attendanceStatus));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    overallAttendancePercentage,
    presentCount,
    absentCount,
    lateCount,
    classesAttended,
    totalClasses,
    attendanceStatus,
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
    required final double overallAttendancePercentage,
    required final int presentCount,
    required final int absentCount,
    required final int lateCount,
    required final int classesAttended,
    required final int totalClasses,
    required final String attendanceStatus,
  }) = _$AttendanceSummaryModelImpl;

  factory _AttendanceSummaryModel.fromJson(Map<String, dynamic> json) =
      _$AttendanceSummaryModelImpl.fromJson;

  @override
  double get overallAttendancePercentage;
  @override
  int get presentCount;
  @override
  int get absentCount;
  @override
  int get lateCount;
  @override
  int get classesAttended;
  @override
  int get totalClasses;
  @override
  String get attendanceStatus;

  /// Create a copy of AttendanceSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AttendanceSummaryModelImplCopyWith<_$AttendanceSummaryModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

TodayClassModel _$TodayClassModelFromJson(Map<String, dynamic> json) {
  return _TodayClassModel.fromJson(json);
}

/// @nodoc
mixin _$TodayClassModel {
  String get subject => throw _privateConstructorUsedError;
  String get facultyName => throw _privateConstructorUsedError;
  String get room => throw _privateConstructorUsedError;
  String get startTime => throw _privateConstructorUsedError;
  String get endTime => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;

  /// Serializes this TodayClassModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TodayClassModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TodayClassModelCopyWith<TodayClassModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TodayClassModelCopyWith<$Res> {
  factory $TodayClassModelCopyWith(
    TodayClassModel value,
    $Res Function(TodayClassModel) then,
  ) = _$TodayClassModelCopyWithImpl<$Res, TodayClassModel>;
  @useResult
  $Res call({
    String subject,
    String facultyName,
    String room,
    String startTime,
    String endTime,
    String status,
  });
}

/// @nodoc
class _$TodayClassModelCopyWithImpl<$Res, $Val extends TodayClassModel>
    implements $TodayClassModelCopyWith<$Res> {
  _$TodayClassModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TodayClassModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subject = null,
    Object? facultyName = null,
    Object? room = null,
    Object? startTime = null,
    Object? endTime = null,
    Object? status = null,
  }) {
    return _then(
      _value.copyWith(
            subject: null == subject
                ? _value.subject
                : subject // ignore: cast_nullable_to_non_nullable
                      as String,
            facultyName: null == facultyName
                ? _value.facultyName
                : facultyName // ignore: cast_nullable_to_non_nullable
                      as String,
            room: null == room
                ? _value.room
                : room // ignore: cast_nullable_to_non_nullable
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
abstract class _$$TodayClassModelImplCopyWith<$Res>
    implements $TodayClassModelCopyWith<$Res> {
  factory _$$TodayClassModelImplCopyWith(
    _$TodayClassModelImpl value,
    $Res Function(_$TodayClassModelImpl) then,
  ) = __$$TodayClassModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String subject,
    String facultyName,
    String room,
    String startTime,
    String endTime,
    String status,
  });
}

/// @nodoc
class __$$TodayClassModelImplCopyWithImpl<$Res>
    extends _$TodayClassModelCopyWithImpl<$Res, _$TodayClassModelImpl>
    implements _$$TodayClassModelImplCopyWith<$Res> {
  __$$TodayClassModelImplCopyWithImpl(
    _$TodayClassModelImpl _value,
    $Res Function(_$TodayClassModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TodayClassModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subject = null,
    Object? facultyName = null,
    Object? room = null,
    Object? startTime = null,
    Object? endTime = null,
    Object? status = null,
  }) {
    return _then(
      _$TodayClassModelImpl(
        subject: null == subject
            ? _value.subject
            : subject // ignore: cast_nullable_to_non_nullable
                  as String,
        facultyName: null == facultyName
            ? _value.facultyName
            : facultyName // ignore: cast_nullable_to_non_nullable
                  as String,
        room: null == room
            ? _value.room
            : room // ignore: cast_nullable_to_non_nullable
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
class _$TodayClassModelImpl implements _TodayClassModel {
  const _$TodayClassModelImpl({
    required this.subject,
    required this.facultyName,
    required this.room,
    required this.startTime,
    required this.endTime,
    required this.status,
  });

  factory _$TodayClassModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TodayClassModelImplFromJson(json);

  @override
  final String subject;
  @override
  final String facultyName;
  @override
  final String room;
  @override
  final String startTime;
  @override
  final String endTime;
  @override
  final String status;

  @override
  String toString() {
    return 'TodayClassModel(subject: $subject, facultyName: $facultyName, room: $room, startTime: $startTime, endTime: $endTime, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TodayClassModelImpl &&
            (identical(other.subject, subject) || other.subject == subject) &&
            (identical(other.facultyName, facultyName) ||
                other.facultyName == facultyName) &&
            (identical(other.room, room) || other.room == room) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    subject,
    facultyName,
    room,
    startTime,
    endTime,
    status,
  );

  /// Create a copy of TodayClassModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TodayClassModelImplCopyWith<_$TodayClassModelImpl> get copyWith =>
      __$$TodayClassModelImplCopyWithImpl<_$TodayClassModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TodayClassModelImplToJson(this);
  }
}

abstract class _TodayClassModel implements TodayClassModel {
  const factory _TodayClassModel({
    required final String subject,
    required final String facultyName,
    required final String room,
    required final String startTime,
    required final String endTime,
    required final String status,
  }) = _$TodayClassModelImpl;

  factory _TodayClassModel.fromJson(Map<String, dynamic> json) =
      _$TodayClassModelImpl.fromJson;

  @override
  String get subject;
  @override
  String get facultyName;
  @override
  String get room;
  @override
  String get startTime;
  @override
  String get endTime;
  @override
  String get status;

  /// Create a copy of TodayClassModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TodayClassModelImplCopyWith<_$TodayClassModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RecentAttendanceModel _$RecentAttendanceModelFromJson(
  Map<String, dynamic> json,
) {
  return _RecentAttendanceModel.fromJson(json);
}

/// @nodoc
mixin _$RecentAttendanceModel {
  String get date => throw _privateConstructorUsedError;
  String get subject => throw _privateConstructorUsedError;
  String get faculty => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  int get sessionId => throw _privateConstructorUsedError;

  /// Serializes this RecentAttendanceModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RecentAttendanceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RecentAttendanceModelCopyWith<RecentAttendanceModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecentAttendanceModelCopyWith<$Res> {
  factory $RecentAttendanceModelCopyWith(
    RecentAttendanceModel value,
    $Res Function(RecentAttendanceModel) then,
  ) = _$RecentAttendanceModelCopyWithImpl<$Res, RecentAttendanceModel>;
  @useResult
  $Res call({
    String date,
    String subject,
    String faculty,
    String status,
    int sessionId,
  });
}

/// @nodoc
class _$RecentAttendanceModelCopyWithImpl<
  $Res,
  $Val extends RecentAttendanceModel
>
    implements $RecentAttendanceModelCopyWith<$Res> {
  _$RecentAttendanceModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RecentAttendanceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? subject = null,
    Object? faculty = null,
    Object? status = null,
    Object? sessionId = null,
  }) {
    return _then(
      _value.copyWith(
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as String,
            subject: null == subject
                ? _value.subject
                : subject // ignore: cast_nullable_to_non_nullable
                      as String,
            faculty: null == faculty
                ? _value.faculty
                : faculty // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            sessionId: null == sessionId
                ? _value.sessionId
                : sessionId // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RecentAttendanceModelImplCopyWith<$Res>
    implements $RecentAttendanceModelCopyWith<$Res> {
  factory _$$RecentAttendanceModelImplCopyWith(
    _$RecentAttendanceModelImpl value,
    $Res Function(_$RecentAttendanceModelImpl) then,
  ) = __$$RecentAttendanceModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String date,
    String subject,
    String faculty,
    String status,
    int sessionId,
  });
}

/// @nodoc
class __$$RecentAttendanceModelImplCopyWithImpl<$Res>
    extends
        _$RecentAttendanceModelCopyWithImpl<$Res, _$RecentAttendanceModelImpl>
    implements _$$RecentAttendanceModelImplCopyWith<$Res> {
  __$$RecentAttendanceModelImplCopyWithImpl(
    _$RecentAttendanceModelImpl _value,
    $Res Function(_$RecentAttendanceModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RecentAttendanceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? subject = null,
    Object? faculty = null,
    Object? status = null,
    Object? sessionId = null,
  }) {
    return _then(
      _$RecentAttendanceModelImpl(
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as String,
        subject: null == subject
            ? _value.subject
            : subject // ignore: cast_nullable_to_non_nullable
                  as String,
        faculty: null == faculty
            ? _value.faculty
            : faculty // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        sessionId: null == sessionId
            ? _value.sessionId
            : sessionId // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RecentAttendanceModelImpl implements _RecentAttendanceModel {
  const _$RecentAttendanceModelImpl({
    required this.date,
    required this.subject,
    required this.faculty,
    required this.status,
    required this.sessionId,
  });

  factory _$RecentAttendanceModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RecentAttendanceModelImplFromJson(json);

  @override
  final String date;
  @override
  final String subject;
  @override
  final String faculty;
  @override
  final String status;
  @override
  final int sessionId;

  @override
  String toString() {
    return 'RecentAttendanceModel(date: $date, subject: $subject, faculty: $faculty, status: $status, sessionId: $sessionId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecentAttendanceModelImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.subject, subject) || other.subject == subject) &&
            (identical(other.faculty, faculty) || other.faculty == faculty) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, date, subject, faculty, status, sessionId);

  /// Create a copy of RecentAttendanceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RecentAttendanceModelImplCopyWith<_$RecentAttendanceModelImpl>
  get copyWith =>
      __$$RecentAttendanceModelImplCopyWithImpl<_$RecentAttendanceModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RecentAttendanceModelImplToJson(this);
  }
}

abstract class _RecentAttendanceModel implements RecentAttendanceModel {
  const factory _RecentAttendanceModel({
    required final String date,
    required final String subject,
    required final String faculty,
    required final String status,
    required final int sessionId,
  }) = _$RecentAttendanceModelImpl;

  factory _RecentAttendanceModel.fromJson(Map<String, dynamic> json) =
      _$RecentAttendanceModelImpl.fromJson;

  @override
  String get date;
  @override
  String get subject;
  @override
  String get faculty;
  @override
  String get status;
  @override
  int get sessionId;

  /// Create a copy of RecentAttendanceModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RecentAttendanceModelImplCopyWith<_$RecentAttendanceModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ActiveQRSessionModel _$ActiveQRSessionModelFromJson(Map<String, dynamic> json) {
  return _ActiveQRSessionModel.fromJson(json);
}

/// @nodoc
mixin _$ActiveQRSessionModel {
  int get sessionId => throw _privateConstructorUsedError;
  String get subject => throw _privateConstructorUsedError;
  String get faculty => throw _privateConstructorUsedError;
  String get expiresAt => throw _privateConstructorUsedError;
  bool get canScan => throw _privateConstructorUsedError;

  /// Serializes this ActiveQRSessionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ActiveQRSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ActiveQRSessionModelCopyWith<ActiveQRSessionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ActiveQRSessionModelCopyWith<$Res> {
  factory $ActiveQRSessionModelCopyWith(
    ActiveQRSessionModel value,
    $Res Function(ActiveQRSessionModel) then,
  ) = _$ActiveQRSessionModelCopyWithImpl<$Res, ActiveQRSessionModel>;
  @useResult
  $Res call({
    int sessionId,
    String subject,
    String faculty,
    String expiresAt,
    bool canScan,
  });
}

/// @nodoc
class _$ActiveQRSessionModelCopyWithImpl<
  $Res,
  $Val extends ActiveQRSessionModel
>
    implements $ActiveQRSessionModelCopyWith<$Res> {
  _$ActiveQRSessionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ActiveQRSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? subject = null,
    Object? faculty = null,
    Object? expiresAt = null,
    Object? canScan = null,
  }) {
    return _then(
      _value.copyWith(
            sessionId: null == sessionId
                ? _value.sessionId
                : sessionId // ignore: cast_nullable_to_non_nullable
                      as int,
            subject: null == subject
                ? _value.subject
                : subject // ignore: cast_nullable_to_non_nullable
                      as String,
            faculty: null == faculty
                ? _value.faculty
                : faculty // ignore: cast_nullable_to_non_nullable
                      as String,
            expiresAt: null == expiresAt
                ? _value.expiresAt
                : expiresAt // ignore: cast_nullable_to_non_nullable
                      as String,
            canScan: null == canScan
                ? _value.canScan
                : canScan // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ActiveQRSessionModelImplCopyWith<$Res>
    implements $ActiveQRSessionModelCopyWith<$Res> {
  factory _$$ActiveQRSessionModelImplCopyWith(
    _$ActiveQRSessionModelImpl value,
    $Res Function(_$ActiveQRSessionModelImpl) then,
  ) = __$$ActiveQRSessionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int sessionId,
    String subject,
    String faculty,
    String expiresAt,
    bool canScan,
  });
}

/// @nodoc
class __$$ActiveQRSessionModelImplCopyWithImpl<$Res>
    extends _$ActiveQRSessionModelCopyWithImpl<$Res, _$ActiveQRSessionModelImpl>
    implements _$$ActiveQRSessionModelImplCopyWith<$Res> {
  __$$ActiveQRSessionModelImplCopyWithImpl(
    _$ActiveQRSessionModelImpl _value,
    $Res Function(_$ActiveQRSessionModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ActiveQRSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? subject = null,
    Object? faculty = null,
    Object? expiresAt = null,
    Object? canScan = null,
  }) {
    return _then(
      _$ActiveQRSessionModelImpl(
        sessionId: null == sessionId
            ? _value.sessionId
            : sessionId // ignore: cast_nullable_to_non_nullable
                  as int,
        subject: null == subject
            ? _value.subject
            : subject // ignore: cast_nullable_to_non_nullable
                  as String,
        faculty: null == faculty
            ? _value.faculty
            : faculty // ignore: cast_nullable_to_non_nullable
                  as String,
        expiresAt: null == expiresAt
            ? _value.expiresAt
            : expiresAt // ignore: cast_nullable_to_non_nullable
                  as String,
        canScan: null == canScan
            ? _value.canScan
            : canScan // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ActiveQRSessionModelImpl implements _ActiveQRSessionModel {
  const _$ActiveQRSessionModelImpl({
    required this.sessionId,
    required this.subject,
    required this.faculty,
    required this.expiresAt,
    required this.canScan,
  });

  factory _$ActiveQRSessionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ActiveQRSessionModelImplFromJson(json);

  @override
  final int sessionId;
  @override
  final String subject;
  @override
  final String faculty;
  @override
  final String expiresAt;
  @override
  final bool canScan;

  @override
  String toString() {
    return 'ActiveQRSessionModel(sessionId: $sessionId, subject: $subject, faculty: $faculty, expiresAt: $expiresAt, canScan: $canScan)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ActiveQRSessionModelImpl &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            (identical(other.subject, subject) || other.subject == subject) &&
            (identical(other.faculty, faculty) || other.faculty == faculty) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.canScan, canScan) || other.canScan == canScan));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, sessionId, subject, faculty, expiresAt, canScan);

  /// Create a copy of ActiveQRSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ActiveQRSessionModelImplCopyWith<_$ActiveQRSessionModelImpl>
  get copyWith =>
      __$$ActiveQRSessionModelImplCopyWithImpl<_$ActiveQRSessionModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ActiveQRSessionModelImplToJson(this);
  }
}

abstract class _ActiveQRSessionModel implements ActiveQRSessionModel {
  const factory _ActiveQRSessionModel({
    required final int sessionId,
    required final String subject,
    required final String faculty,
    required final String expiresAt,
    required final bool canScan,
  }) = _$ActiveQRSessionModelImpl;

  factory _ActiveQRSessionModel.fromJson(Map<String, dynamic> json) =
      _$ActiveQRSessionModelImpl.fromJson;

  @override
  int get sessionId;
  @override
  String get subject;
  @override
  String get faculty;
  @override
  String get expiresAt;
  @override
  bool get canScan;

  /// Create a copy of ActiveQRSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ActiveQRSessionModelImplCopyWith<_$ActiveQRSessionModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

UpcomingClassModel _$UpcomingClassModelFromJson(Map<String, dynamic> json) {
  return _UpcomingClassModel.fromJson(json);
}

/// @nodoc
mixin _$UpcomingClassModel {
  String get subjectCode => throw _privateConstructorUsedError;
  String get subjectName => throw _privateConstructorUsedError;
  String get facultyName => throw _privateConstructorUsedError;
  String get startTime => throw _privateConstructorUsedError;
  String get endTime => throw _privateConstructorUsedError;
  String get room => throw _privateConstructorUsedError;
  int get remainingMinutes => throw _privateConstructorUsedError;

  /// Serializes this UpcomingClassModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UpcomingClassModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UpcomingClassModelCopyWith<UpcomingClassModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpcomingClassModelCopyWith<$Res> {
  factory $UpcomingClassModelCopyWith(
    UpcomingClassModel value,
    $Res Function(UpcomingClassModel) then,
  ) = _$UpcomingClassModelCopyWithImpl<$Res, UpcomingClassModel>;
  @useResult
  $Res call({
    String subjectCode,
    String subjectName,
    String facultyName,
    String startTime,
    String endTime,
    String room,
    int remainingMinutes,
  });
}

/// @nodoc
class _$UpcomingClassModelCopyWithImpl<$Res, $Val extends UpcomingClassModel>
    implements $UpcomingClassModelCopyWith<$Res> {
  _$UpcomingClassModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UpcomingClassModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subjectCode = null,
    Object? subjectName = null,
    Object? facultyName = null,
    Object? startTime = null,
    Object? endTime = null,
    Object? room = null,
    Object? remainingMinutes = null,
  }) {
    return _then(
      _value.copyWith(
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
            startTime: null == startTime
                ? _value.startTime
                : startTime // ignore: cast_nullable_to_non_nullable
                      as String,
            endTime: null == endTime
                ? _value.endTime
                : endTime // ignore: cast_nullable_to_non_nullable
                      as String,
            room: null == room
                ? _value.room
                : room // ignore: cast_nullable_to_non_nullable
                      as String,
            remainingMinutes: null == remainingMinutes
                ? _value.remainingMinutes
                : remainingMinutes // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UpcomingClassModelImplCopyWith<$Res>
    implements $UpcomingClassModelCopyWith<$Res> {
  factory _$$UpcomingClassModelImplCopyWith(
    _$UpcomingClassModelImpl value,
    $Res Function(_$UpcomingClassModelImpl) then,
  ) = __$$UpcomingClassModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String subjectCode,
    String subjectName,
    String facultyName,
    String startTime,
    String endTime,
    String room,
    int remainingMinutes,
  });
}

/// @nodoc
class __$$UpcomingClassModelImplCopyWithImpl<$Res>
    extends _$UpcomingClassModelCopyWithImpl<$Res, _$UpcomingClassModelImpl>
    implements _$$UpcomingClassModelImplCopyWith<$Res> {
  __$$UpcomingClassModelImplCopyWithImpl(
    _$UpcomingClassModelImpl _value,
    $Res Function(_$UpcomingClassModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UpcomingClassModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subjectCode = null,
    Object? subjectName = null,
    Object? facultyName = null,
    Object? startTime = null,
    Object? endTime = null,
    Object? room = null,
    Object? remainingMinutes = null,
  }) {
    return _then(
      _$UpcomingClassModelImpl(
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
        startTime: null == startTime
            ? _value.startTime
            : startTime // ignore: cast_nullable_to_non_nullable
                  as String,
        endTime: null == endTime
            ? _value.endTime
            : endTime // ignore: cast_nullable_to_non_nullable
                  as String,
        room: null == room
            ? _value.room
            : room // ignore: cast_nullable_to_non_nullable
                  as String,
        remainingMinutes: null == remainingMinutes
            ? _value.remainingMinutes
            : remainingMinutes // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UpcomingClassModelImpl implements _UpcomingClassModel {
  const _$UpcomingClassModelImpl({
    required this.subjectCode,
    required this.subjectName,
    required this.facultyName,
    required this.startTime,
    required this.endTime,
    required this.room,
    required this.remainingMinutes,
  });

  factory _$UpcomingClassModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpcomingClassModelImplFromJson(json);

  @override
  final String subjectCode;
  @override
  final String subjectName;
  @override
  final String facultyName;
  @override
  final String startTime;
  @override
  final String endTime;
  @override
  final String room;
  @override
  final int remainingMinutes;

  @override
  String toString() {
    return 'UpcomingClassModel(subjectCode: $subjectCode, subjectName: $subjectName, facultyName: $facultyName, startTime: $startTime, endTime: $endTime, room: $room, remainingMinutes: $remainingMinutes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpcomingClassModelImpl &&
            (identical(other.subjectCode, subjectCode) ||
                other.subjectCode == subjectCode) &&
            (identical(other.subjectName, subjectName) ||
                other.subjectName == subjectName) &&
            (identical(other.facultyName, facultyName) ||
                other.facultyName == facultyName) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.room, room) || other.room == room) &&
            (identical(other.remainingMinutes, remainingMinutes) ||
                other.remainingMinutes == remainingMinutes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    subjectCode,
    subjectName,
    facultyName,
    startTime,
    endTime,
    room,
    remainingMinutes,
  );

  /// Create a copy of UpcomingClassModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpcomingClassModelImplCopyWith<_$UpcomingClassModelImpl> get copyWith =>
      __$$UpcomingClassModelImplCopyWithImpl<_$UpcomingClassModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$UpcomingClassModelImplToJson(this);
  }
}

abstract class _UpcomingClassModel implements UpcomingClassModel {
  const factory _UpcomingClassModel({
    required final String subjectCode,
    required final String subjectName,
    required final String facultyName,
    required final String startTime,
    required final String endTime,
    required final String room,
    required final int remainingMinutes,
  }) = _$UpcomingClassModelImpl;

  factory _UpcomingClassModel.fromJson(Map<String, dynamic> json) =
      _$UpcomingClassModelImpl.fromJson;

  @override
  String get subjectCode;
  @override
  String get subjectName;
  @override
  String get facultyName;
  @override
  String get startTime;
  @override
  String get endTime;
  @override
  String get room;
  @override
  int get remainingMinutes;

  /// Create a copy of UpcomingClassModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpcomingClassModelImplCopyWith<_$UpcomingClassModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AcademicInfoModel _$AcademicInfoModelFromJson(Map<String, dynamic> json) {
  return _AcademicInfoModel.fromJson(json);
}

/// @nodoc
mixin _$AcademicInfoModel {
  String get currentSemester => throw _privateConstructorUsedError;
  String get department => throw _privateConstructorUsedError;
  String get course => throw _privateConstructorUsedError;
  String get academicYear => throw _privateConstructorUsedError;
  String get advisorName => throw _privateConstructorUsedError;

  /// Serializes this AcademicInfoModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AcademicInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AcademicInfoModelCopyWith<AcademicInfoModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AcademicInfoModelCopyWith<$Res> {
  factory $AcademicInfoModelCopyWith(
    AcademicInfoModel value,
    $Res Function(AcademicInfoModel) then,
  ) = _$AcademicInfoModelCopyWithImpl<$Res, AcademicInfoModel>;
  @useResult
  $Res call({
    String currentSemester,
    String department,
    String course,
    String academicYear,
    String advisorName,
  });
}

/// @nodoc
class _$AcademicInfoModelCopyWithImpl<$Res, $Val extends AcademicInfoModel>
    implements $AcademicInfoModelCopyWith<$Res> {
  _$AcademicInfoModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AcademicInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentSemester = null,
    Object? department = null,
    Object? course = null,
    Object? academicYear = null,
    Object? advisorName = null,
  }) {
    return _then(
      _value.copyWith(
            currentSemester: null == currentSemester
                ? _value.currentSemester
                : currentSemester // ignore: cast_nullable_to_non_nullable
                      as String,
            department: null == department
                ? _value.department
                : department // ignore: cast_nullable_to_non_nullable
                      as String,
            course: null == course
                ? _value.course
                : course // ignore: cast_nullable_to_non_nullable
                      as String,
            academicYear: null == academicYear
                ? _value.academicYear
                : academicYear // ignore: cast_nullable_to_non_nullable
                      as String,
            advisorName: null == advisorName
                ? _value.advisorName
                : advisorName // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AcademicInfoModelImplCopyWith<$Res>
    implements $AcademicInfoModelCopyWith<$Res> {
  factory _$$AcademicInfoModelImplCopyWith(
    _$AcademicInfoModelImpl value,
    $Res Function(_$AcademicInfoModelImpl) then,
  ) = __$$AcademicInfoModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String currentSemester,
    String department,
    String course,
    String academicYear,
    String advisorName,
  });
}

/// @nodoc
class __$$AcademicInfoModelImplCopyWithImpl<$Res>
    extends _$AcademicInfoModelCopyWithImpl<$Res, _$AcademicInfoModelImpl>
    implements _$$AcademicInfoModelImplCopyWith<$Res> {
  __$$AcademicInfoModelImplCopyWithImpl(
    _$AcademicInfoModelImpl _value,
    $Res Function(_$AcademicInfoModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AcademicInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentSemester = null,
    Object? department = null,
    Object? course = null,
    Object? academicYear = null,
    Object? advisorName = null,
  }) {
    return _then(
      _$AcademicInfoModelImpl(
        currentSemester: null == currentSemester
            ? _value.currentSemester
            : currentSemester // ignore: cast_nullable_to_non_nullable
                  as String,
        department: null == department
            ? _value.department
            : department // ignore: cast_nullable_to_non_nullable
                  as String,
        course: null == course
            ? _value.course
            : course // ignore: cast_nullable_to_non_nullable
                  as String,
        academicYear: null == academicYear
            ? _value.academicYear
            : academicYear // ignore: cast_nullable_to_non_nullable
                  as String,
        advisorName: null == advisorName
            ? _value.advisorName
            : advisorName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AcademicInfoModelImpl implements _AcademicInfoModel {
  const _$AcademicInfoModelImpl({
    required this.currentSemester,
    required this.department,
    required this.course,
    required this.academicYear,
    required this.advisorName,
  });

  factory _$AcademicInfoModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AcademicInfoModelImplFromJson(json);

  @override
  final String currentSemester;
  @override
  final String department;
  @override
  final String course;
  @override
  final String academicYear;
  @override
  final String advisorName;

  @override
  String toString() {
    return 'AcademicInfoModel(currentSemester: $currentSemester, department: $department, course: $course, academicYear: $academicYear, advisorName: $advisorName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AcademicInfoModelImpl &&
            (identical(other.currentSemester, currentSemester) ||
                other.currentSemester == currentSemester) &&
            (identical(other.department, department) ||
                other.department == department) &&
            (identical(other.course, course) || other.course == course) &&
            (identical(other.academicYear, academicYear) ||
                other.academicYear == academicYear) &&
            (identical(other.advisorName, advisorName) ||
                other.advisorName == advisorName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    currentSemester,
    department,
    course,
    academicYear,
    advisorName,
  );

  /// Create a copy of AcademicInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AcademicInfoModelImplCopyWith<_$AcademicInfoModelImpl> get copyWith =>
      __$$AcademicInfoModelImplCopyWithImpl<_$AcademicInfoModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AcademicInfoModelImplToJson(this);
  }
}

abstract class _AcademicInfoModel implements AcademicInfoModel {
  const factory _AcademicInfoModel({
    required final String currentSemester,
    required final String department,
    required final String course,
    required final String academicYear,
    required final String advisorName,
  }) = _$AcademicInfoModelImpl;

  factory _AcademicInfoModel.fromJson(Map<String, dynamic> json) =
      _$AcademicInfoModelImpl.fromJson;

  @override
  String get currentSemester;
  @override
  String get department;
  @override
  String get course;
  @override
  String get academicYear;
  @override
  String get advisorName;

  /// Create a copy of AcademicInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AcademicInfoModelImplCopyWith<_$AcademicInfoModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

NotificationModel _$NotificationModelFromJson(Map<String, dynamic> json) {
  return _NotificationModel.fromJson(json);
}

/// @nodoc
mixin _$NotificationModel {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'read')
  bool get isRead => throw _privateConstructorUsedError;

  /// Serializes this NotificationModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NotificationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NotificationModelCopyWith<NotificationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NotificationModelCopyWith<$Res> {
  factory $NotificationModelCopyWith(
    NotificationModel value,
    $Res Function(NotificationModel) then,
  ) = _$NotificationModelCopyWithImpl<$Res, NotificationModel>;
  @useResult
  $Res call({
    String id,
    String title,
    String message,
    String type,
    String createdAt,
    @JsonKey(name: 'read') bool isRead,
  });
}

/// @nodoc
class _$NotificationModelCopyWithImpl<$Res, $Val extends NotificationModel>
    implements $NotificationModelCopyWith<$Res> {
  _$NotificationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NotificationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? message = null,
    Object? type = null,
    Object? createdAt = null,
    Object? isRead = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String,
            isRead: null == isRead
                ? _value.isRead
                : isRead // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NotificationModelImplCopyWith<$Res>
    implements $NotificationModelCopyWith<$Res> {
  factory _$$NotificationModelImplCopyWith(
    _$NotificationModelImpl value,
    $Res Function(_$NotificationModelImpl) then,
  ) = __$$NotificationModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String title,
    String message,
    String type,
    String createdAt,
    @JsonKey(name: 'read') bool isRead,
  });
}

/// @nodoc
class __$$NotificationModelImplCopyWithImpl<$Res>
    extends _$NotificationModelCopyWithImpl<$Res, _$NotificationModelImpl>
    implements _$$NotificationModelImplCopyWith<$Res> {
  __$$NotificationModelImplCopyWithImpl(
    _$NotificationModelImpl _value,
    $Res Function(_$NotificationModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NotificationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? message = null,
    Object? type = null,
    Object? createdAt = null,
    Object? isRead = null,
  }) {
    return _then(
      _$NotificationModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String,
        isRead: null == isRead
            ? _value.isRead
            : isRead // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$NotificationModelImpl implements _NotificationModel {
  const _$NotificationModelImpl({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.createdAt,
    @JsonKey(name: 'read') required this.isRead,
  });

  factory _$NotificationModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$NotificationModelImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String message;
  @override
  final String type;
  @override
  final String createdAt;
  @override
  @JsonKey(name: 'read')
  final bool isRead;

  @override
  String toString() {
    return 'NotificationModel(id: $id, title: $title, message: $message, type: $type, createdAt: $createdAt, isRead: $isRead)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotificationModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.isRead, isRead) || other.isRead == isRead));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, title, message, type, createdAt, isRead);

  /// Create a copy of NotificationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NotificationModelImplCopyWith<_$NotificationModelImpl> get copyWith =>
      __$$NotificationModelImplCopyWithImpl<_$NotificationModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$NotificationModelImplToJson(this);
  }
}

abstract class _NotificationModel implements NotificationModel {
  const factory _NotificationModel({
    required final String id,
    required final String title,
    required final String message,
    required final String type,
    required final String createdAt,
    @JsonKey(name: 'read') required final bool isRead,
  }) = _$NotificationModelImpl;

  factory _NotificationModel.fromJson(Map<String, dynamic> json) =
      _$NotificationModelImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get message;
  @override
  String get type;
  @override
  String get createdAt;
  @override
  @JsonKey(name: 'read')
  bool get isRead;

  /// Create a copy of NotificationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NotificationModelImplCopyWith<_$NotificationModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DashboardStatisticsModel _$DashboardStatisticsModelFromJson(
  Map<String, dynamic> json,
) {
  return _DashboardStatisticsModel.fromJson(json);
}

/// @nodoc
mixin _$DashboardStatisticsModel {
  String get currentSemester => throw _privateConstructorUsedError;
  int get todayClassesCount => throw _privateConstructorUsedError;
  int get todayAttendanceCount => throw _privateConstructorUsedError;
  double get overallPercentage => throw _privateConstructorUsedError;
  int get pendingAttendanceCount => throw _privateConstructorUsedError;

  /// Serializes this DashboardStatisticsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DashboardStatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DashboardStatisticsModelCopyWith<DashboardStatisticsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DashboardStatisticsModelCopyWith<$Res> {
  factory $DashboardStatisticsModelCopyWith(
    DashboardStatisticsModel value,
    $Res Function(DashboardStatisticsModel) then,
  ) = _$DashboardStatisticsModelCopyWithImpl<$Res, DashboardStatisticsModel>;
  @useResult
  $Res call({
    String currentSemester,
    int todayClassesCount,
    int todayAttendanceCount,
    double overallPercentage,
    int pendingAttendanceCount,
  });
}

/// @nodoc
class _$DashboardStatisticsModelCopyWithImpl<
  $Res,
  $Val extends DashboardStatisticsModel
>
    implements $DashboardStatisticsModelCopyWith<$Res> {
  _$DashboardStatisticsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DashboardStatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentSemester = null,
    Object? todayClassesCount = null,
    Object? todayAttendanceCount = null,
    Object? overallPercentage = null,
    Object? pendingAttendanceCount = null,
  }) {
    return _then(
      _value.copyWith(
            currentSemester: null == currentSemester
                ? _value.currentSemester
                : currentSemester // ignore: cast_nullable_to_non_nullable
                      as String,
            todayClassesCount: null == todayClassesCount
                ? _value.todayClassesCount
                : todayClassesCount // ignore: cast_nullable_to_non_nullable
                      as int,
            todayAttendanceCount: null == todayAttendanceCount
                ? _value.todayAttendanceCount
                : todayAttendanceCount // ignore: cast_nullable_to_non_nullable
                      as int,
            overallPercentage: null == overallPercentage
                ? _value.overallPercentage
                : overallPercentage // ignore: cast_nullable_to_non_nullable
                      as double,
            pendingAttendanceCount: null == pendingAttendanceCount
                ? _value.pendingAttendanceCount
                : pendingAttendanceCount // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DashboardStatisticsModelImplCopyWith<$Res>
    implements $DashboardStatisticsModelCopyWith<$Res> {
  factory _$$DashboardStatisticsModelImplCopyWith(
    _$DashboardStatisticsModelImpl value,
    $Res Function(_$DashboardStatisticsModelImpl) then,
  ) = __$$DashboardStatisticsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String currentSemester,
    int todayClassesCount,
    int todayAttendanceCount,
    double overallPercentage,
    int pendingAttendanceCount,
  });
}

/// @nodoc
class __$$DashboardStatisticsModelImplCopyWithImpl<$Res>
    extends
        _$DashboardStatisticsModelCopyWithImpl<
          $Res,
          _$DashboardStatisticsModelImpl
        >
    implements _$$DashboardStatisticsModelImplCopyWith<$Res> {
  __$$DashboardStatisticsModelImplCopyWithImpl(
    _$DashboardStatisticsModelImpl _value,
    $Res Function(_$DashboardStatisticsModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DashboardStatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentSemester = null,
    Object? todayClassesCount = null,
    Object? todayAttendanceCount = null,
    Object? overallPercentage = null,
    Object? pendingAttendanceCount = null,
  }) {
    return _then(
      _$DashboardStatisticsModelImpl(
        currentSemester: null == currentSemester
            ? _value.currentSemester
            : currentSemester // ignore: cast_nullable_to_non_nullable
                  as String,
        todayClassesCount: null == todayClassesCount
            ? _value.todayClassesCount
            : todayClassesCount // ignore: cast_nullable_to_non_nullable
                  as int,
        todayAttendanceCount: null == todayAttendanceCount
            ? _value.todayAttendanceCount
            : todayAttendanceCount // ignore: cast_nullable_to_non_nullable
                  as int,
        overallPercentage: null == overallPercentage
            ? _value.overallPercentage
            : overallPercentage // ignore: cast_nullable_to_non_nullable
                  as double,
        pendingAttendanceCount: null == pendingAttendanceCount
            ? _value.pendingAttendanceCount
            : pendingAttendanceCount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DashboardStatisticsModelImpl implements _DashboardStatisticsModel {
  const _$DashboardStatisticsModelImpl({
    required this.currentSemester,
    required this.todayClassesCount,
    required this.todayAttendanceCount,
    required this.overallPercentage,
    required this.pendingAttendanceCount,
  });

  factory _$DashboardStatisticsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DashboardStatisticsModelImplFromJson(json);

  @override
  final String currentSemester;
  @override
  final int todayClassesCount;
  @override
  final int todayAttendanceCount;
  @override
  final double overallPercentage;
  @override
  final int pendingAttendanceCount;

  @override
  String toString() {
    return 'DashboardStatisticsModel(currentSemester: $currentSemester, todayClassesCount: $todayClassesCount, todayAttendanceCount: $todayAttendanceCount, overallPercentage: $overallPercentage, pendingAttendanceCount: $pendingAttendanceCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DashboardStatisticsModelImpl &&
            (identical(other.currentSemester, currentSemester) ||
                other.currentSemester == currentSemester) &&
            (identical(other.todayClassesCount, todayClassesCount) ||
                other.todayClassesCount == todayClassesCount) &&
            (identical(other.todayAttendanceCount, todayAttendanceCount) ||
                other.todayAttendanceCount == todayAttendanceCount) &&
            (identical(other.overallPercentage, overallPercentage) ||
                other.overallPercentage == overallPercentage) &&
            (identical(other.pendingAttendanceCount, pendingAttendanceCount) ||
                other.pendingAttendanceCount == pendingAttendanceCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    currentSemester,
    todayClassesCount,
    todayAttendanceCount,
    overallPercentage,
    pendingAttendanceCount,
  );

  /// Create a copy of DashboardStatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DashboardStatisticsModelImplCopyWith<_$DashboardStatisticsModelImpl>
  get copyWith =>
      __$$DashboardStatisticsModelImplCopyWithImpl<
        _$DashboardStatisticsModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DashboardStatisticsModelImplToJson(this);
  }
}

abstract class _DashboardStatisticsModel implements DashboardStatisticsModel {
  const factory _DashboardStatisticsModel({
    required final String currentSemester,
    required final int todayClassesCount,
    required final int todayAttendanceCount,
    required final double overallPercentage,
    required final int pendingAttendanceCount,
  }) = _$DashboardStatisticsModelImpl;

  factory _DashboardStatisticsModel.fromJson(Map<String, dynamic> json) =
      _$DashboardStatisticsModelImpl.fromJson;

  @override
  String get currentSemester;
  @override
  int get todayClassesCount;
  @override
  int get todayAttendanceCount;
  @override
  double get overallPercentage;
  @override
  int get pendingAttendanceCount;

  /// Create a copy of DashboardStatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DashboardStatisticsModelImplCopyWith<_$DashboardStatisticsModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

QuickActionModel _$QuickActionModelFromJson(Map<String, dynamic> json) {
  return _QuickActionModel.fromJson(json);
}

/// @nodoc
mixin _$QuickActionModel {
  String get title => throw _privateConstructorUsedError;
  bool get enabled => throw _privateConstructorUsedError;
  String get icon => throw _privateConstructorUsedError;

  /// Serializes this QuickActionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QuickActionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuickActionModelCopyWith<QuickActionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuickActionModelCopyWith<$Res> {
  factory $QuickActionModelCopyWith(
    QuickActionModel value,
    $Res Function(QuickActionModel) then,
  ) = _$QuickActionModelCopyWithImpl<$Res, QuickActionModel>;
  @useResult
  $Res call({String title, bool enabled, String icon});
}

/// @nodoc
class _$QuickActionModelCopyWithImpl<$Res, $Val extends QuickActionModel>
    implements $QuickActionModelCopyWith<$Res> {
  _$QuickActionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuickActionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? enabled = null,
    Object? icon = null,
  }) {
    return _then(
      _value.copyWith(
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            icon: null == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$QuickActionModelImplCopyWith<$Res>
    implements $QuickActionModelCopyWith<$Res> {
  factory _$$QuickActionModelImplCopyWith(
    _$QuickActionModelImpl value,
    $Res Function(_$QuickActionModelImpl) then,
  ) = __$$QuickActionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String title, bool enabled, String icon});
}

/// @nodoc
class __$$QuickActionModelImplCopyWithImpl<$Res>
    extends _$QuickActionModelCopyWithImpl<$Res, _$QuickActionModelImpl>
    implements _$$QuickActionModelImplCopyWith<$Res> {
  __$$QuickActionModelImplCopyWithImpl(
    _$QuickActionModelImpl _value,
    $Res Function(_$QuickActionModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuickActionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? enabled = null,
    Object? icon = null,
  }) {
    return _then(
      _$QuickActionModelImpl(
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        icon: null == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$QuickActionModelImpl implements _QuickActionModel {
  const _$QuickActionModelImpl({
    required this.title,
    required this.enabled,
    required this.icon,
  });

  factory _$QuickActionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuickActionModelImplFromJson(json);

  @override
  final String title;
  @override
  final bool enabled;
  @override
  final String icon;

  @override
  String toString() {
    return 'QuickActionModel(title: $title, enabled: $enabled, icon: $icon)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuickActionModelImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            (identical(other.icon, icon) || other.icon == icon));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, title, enabled, icon);

  /// Create a copy of QuickActionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuickActionModelImplCopyWith<_$QuickActionModelImpl> get copyWith =>
      __$$QuickActionModelImplCopyWithImpl<_$QuickActionModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$QuickActionModelImplToJson(this);
  }
}

abstract class _QuickActionModel implements QuickActionModel {
  const factory _QuickActionModel({
    required final String title,
    required final bool enabled,
    required final String icon,
  }) = _$QuickActionModelImpl;

  factory _QuickActionModel.fromJson(Map<String, dynamic> json) =
      _$QuickActionModelImpl.fromJson;

  @override
  String get title;
  @override
  bool get enabled;
  @override
  String get icon;

  /// Create a copy of QuickActionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuickActionModelImplCopyWith<_$QuickActionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StudentDashboardModel _$StudentDashboardModelFromJson(
  Map<String, dynamic> json,
) {
  return _StudentDashboardModel.fromJson(json);
}

/// @nodoc
mixin _$StudentDashboardModel {
  StudentInfoModel get profile => throw _privateConstructorUsedError;
  AttendanceSummaryModel get statistics => throw _privateConstructorUsedError;
  List<TodayClassModel> get todayClasses => throw _privateConstructorUsedError;
  List<RecentAttendanceModel> get recentAttendance =>
      throw _privateConstructorUsedError;
  ActiveQRSessionModel? get activeSession => throw _privateConstructorUsedError;
  List<UpcomingClassModel> get upcomingClasses =>
      throw _privateConstructorUsedError;
  AcademicInfoModel get academicInfo => throw _privateConstructorUsedError;
  List<NotificationModel> get notifications =>
      throw _privateConstructorUsedError;
  int get unreadNotificationCount => throw _privateConstructorUsedError;
  DashboardStatisticsModel get dashboardStats =>
      throw _privateConstructorUsedError;
  List<QuickActionModel> get quickActions => throw _privateConstructorUsedError;

  /// Serializes this StudentDashboardModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StudentDashboardModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StudentDashboardModelCopyWith<StudentDashboardModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StudentDashboardModelCopyWith<$Res> {
  factory $StudentDashboardModelCopyWith(
    StudentDashboardModel value,
    $Res Function(StudentDashboardModel) then,
  ) = _$StudentDashboardModelCopyWithImpl<$Res, StudentDashboardModel>;
  @useResult
  $Res call({
    StudentInfoModel profile,
    AttendanceSummaryModel statistics,
    List<TodayClassModel> todayClasses,
    List<RecentAttendanceModel> recentAttendance,
    ActiveQRSessionModel? activeSession,
    List<UpcomingClassModel> upcomingClasses,
    AcademicInfoModel academicInfo,
    List<NotificationModel> notifications,
    int unreadNotificationCount,
    DashboardStatisticsModel dashboardStats,
    List<QuickActionModel> quickActions,
  });

  $StudentInfoModelCopyWith<$Res> get profile;
  $AttendanceSummaryModelCopyWith<$Res> get statistics;
  $ActiveQRSessionModelCopyWith<$Res>? get activeSession;
  $AcademicInfoModelCopyWith<$Res> get academicInfo;
  $DashboardStatisticsModelCopyWith<$Res> get dashboardStats;
}

/// @nodoc
class _$StudentDashboardModelCopyWithImpl<
  $Res,
  $Val extends StudentDashboardModel
>
    implements $StudentDashboardModelCopyWith<$Res> {
  _$StudentDashboardModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StudentDashboardModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? profile = null,
    Object? statistics = null,
    Object? todayClasses = null,
    Object? recentAttendance = null,
    Object? activeSession = freezed,
    Object? upcomingClasses = null,
    Object? academicInfo = null,
    Object? notifications = null,
    Object? unreadNotificationCount = null,
    Object? dashboardStats = null,
    Object? quickActions = null,
  }) {
    return _then(
      _value.copyWith(
            profile: null == profile
                ? _value.profile
                : profile // ignore: cast_nullable_to_non_nullable
                      as StudentInfoModel,
            statistics: null == statistics
                ? _value.statistics
                : statistics // ignore: cast_nullable_to_non_nullable
                      as AttendanceSummaryModel,
            todayClasses: null == todayClasses
                ? _value.todayClasses
                : todayClasses // ignore: cast_nullable_to_non_nullable
                      as List<TodayClassModel>,
            recentAttendance: null == recentAttendance
                ? _value.recentAttendance
                : recentAttendance // ignore: cast_nullable_to_non_nullable
                      as List<RecentAttendanceModel>,
            activeSession: freezed == activeSession
                ? _value.activeSession
                : activeSession // ignore: cast_nullable_to_non_nullable
                      as ActiveQRSessionModel?,
            upcomingClasses: null == upcomingClasses
                ? _value.upcomingClasses
                : upcomingClasses // ignore: cast_nullable_to_non_nullable
                      as List<UpcomingClassModel>,
            academicInfo: null == academicInfo
                ? _value.academicInfo
                : academicInfo // ignore: cast_nullable_to_non_nullable
                      as AcademicInfoModel,
            notifications: null == notifications
                ? _value.notifications
                : notifications // ignore: cast_nullable_to_non_nullable
                      as List<NotificationModel>,
            unreadNotificationCount: null == unreadNotificationCount
                ? _value.unreadNotificationCount
                : unreadNotificationCount // ignore: cast_nullable_to_non_nullable
                      as int,
            dashboardStats: null == dashboardStats
                ? _value.dashboardStats
                : dashboardStats // ignore: cast_nullable_to_non_nullable
                      as DashboardStatisticsModel,
            quickActions: null == quickActions
                ? _value.quickActions
                : quickActions // ignore: cast_nullable_to_non_nullable
                      as List<QuickActionModel>,
          )
          as $Val,
    );
  }

  /// Create a copy of StudentDashboardModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StudentInfoModelCopyWith<$Res> get profile {
    return $StudentInfoModelCopyWith<$Res>(_value.profile, (value) {
      return _then(_value.copyWith(profile: value) as $Val);
    });
  }

  /// Create a copy of StudentDashboardModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AttendanceSummaryModelCopyWith<$Res> get statistics {
    return $AttendanceSummaryModelCopyWith<$Res>(_value.statistics, (value) {
      return _then(_value.copyWith(statistics: value) as $Val);
    });
  }

  /// Create a copy of StudentDashboardModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ActiveQRSessionModelCopyWith<$Res>? get activeSession {
    if (_value.activeSession == null) {
      return null;
    }

    return $ActiveQRSessionModelCopyWith<$Res>(_value.activeSession!, (value) {
      return _then(_value.copyWith(activeSession: value) as $Val);
    });
  }

  /// Create a copy of StudentDashboardModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AcademicInfoModelCopyWith<$Res> get academicInfo {
    return $AcademicInfoModelCopyWith<$Res>(_value.academicInfo, (value) {
      return _then(_value.copyWith(academicInfo: value) as $Val);
    });
  }

  /// Create a copy of StudentDashboardModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DashboardStatisticsModelCopyWith<$Res> get dashboardStats {
    return $DashboardStatisticsModelCopyWith<$Res>(_value.dashboardStats, (
      value,
    ) {
      return _then(_value.copyWith(dashboardStats: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$StudentDashboardModelImplCopyWith<$Res>
    implements $StudentDashboardModelCopyWith<$Res> {
  factory _$$StudentDashboardModelImplCopyWith(
    _$StudentDashboardModelImpl value,
    $Res Function(_$StudentDashboardModelImpl) then,
  ) = __$$StudentDashboardModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    StudentInfoModel profile,
    AttendanceSummaryModel statistics,
    List<TodayClassModel> todayClasses,
    List<RecentAttendanceModel> recentAttendance,
    ActiveQRSessionModel? activeSession,
    List<UpcomingClassModel> upcomingClasses,
    AcademicInfoModel academicInfo,
    List<NotificationModel> notifications,
    int unreadNotificationCount,
    DashboardStatisticsModel dashboardStats,
    List<QuickActionModel> quickActions,
  });

  @override
  $StudentInfoModelCopyWith<$Res> get profile;
  @override
  $AttendanceSummaryModelCopyWith<$Res> get statistics;
  @override
  $ActiveQRSessionModelCopyWith<$Res>? get activeSession;
  @override
  $AcademicInfoModelCopyWith<$Res> get academicInfo;
  @override
  $DashboardStatisticsModelCopyWith<$Res> get dashboardStats;
}

/// @nodoc
class __$$StudentDashboardModelImplCopyWithImpl<$Res>
    extends
        _$StudentDashboardModelCopyWithImpl<$Res, _$StudentDashboardModelImpl>
    implements _$$StudentDashboardModelImplCopyWith<$Res> {
  __$$StudentDashboardModelImplCopyWithImpl(
    _$StudentDashboardModelImpl _value,
    $Res Function(_$StudentDashboardModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StudentDashboardModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? profile = null,
    Object? statistics = null,
    Object? todayClasses = null,
    Object? recentAttendance = null,
    Object? activeSession = freezed,
    Object? upcomingClasses = null,
    Object? academicInfo = null,
    Object? notifications = null,
    Object? unreadNotificationCount = null,
    Object? dashboardStats = null,
    Object? quickActions = null,
  }) {
    return _then(
      _$StudentDashboardModelImpl(
        profile: null == profile
            ? _value.profile
            : profile // ignore: cast_nullable_to_non_nullable
                  as StudentInfoModel,
        statistics: null == statistics
            ? _value.statistics
            : statistics // ignore: cast_nullable_to_non_nullable
                  as AttendanceSummaryModel,
        todayClasses: null == todayClasses
            ? _value._todayClasses
            : todayClasses // ignore: cast_nullable_to_non_nullable
                  as List<TodayClassModel>,
        recentAttendance: null == recentAttendance
            ? _value._recentAttendance
            : recentAttendance // ignore: cast_nullable_to_non_nullable
                  as List<RecentAttendanceModel>,
        activeSession: freezed == activeSession
            ? _value.activeSession
            : activeSession // ignore: cast_nullable_to_non_nullable
                  as ActiveQRSessionModel?,
        upcomingClasses: null == upcomingClasses
            ? _value._upcomingClasses
            : upcomingClasses // ignore: cast_nullable_to_non_nullable
                  as List<UpcomingClassModel>,
        academicInfo: null == academicInfo
            ? _value.academicInfo
            : academicInfo // ignore: cast_nullable_to_non_nullable
                  as AcademicInfoModel,
        notifications: null == notifications
            ? _value._notifications
            : notifications // ignore: cast_nullable_to_non_nullable
                  as List<NotificationModel>,
        unreadNotificationCount: null == unreadNotificationCount
            ? _value.unreadNotificationCount
            : unreadNotificationCount // ignore: cast_nullable_to_non_nullable
                  as int,
        dashboardStats: null == dashboardStats
            ? _value.dashboardStats
            : dashboardStats // ignore: cast_nullable_to_non_nullable
                  as DashboardStatisticsModel,
        quickActions: null == quickActions
            ? _value._quickActions
            : quickActions // ignore: cast_nullable_to_non_nullable
                  as List<QuickActionModel>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StudentDashboardModelImpl implements _StudentDashboardModel {
  const _$StudentDashboardModelImpl({
    required this.profile,
    required this.statistics,
    required final List<TodayClassModel> todayClasses,
    required final List<RecentAttendanceModel> recentAttendance,
    this.activeSession,
    required final List<UpcomingClassModel> upcomingClasses,
    required this.academicInfo,
    required final List<NotificationModel> notifications,
    required this.unreadNotificationCount,
    required this.dashboardStats,
    required final List<QuickActionModel> quickActions,
  }) : _todayClasses = todayClasses,
       _recentAttendance = recentAttendance,
       _upcomingClasses = upcomingClasses,
       _notifications = notifications,
       _quickActions = quickActions;

  factory _$StudentDashboardModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$StudentDashboardModelImplFromJson(json);

  @override
  final StudentInfoModel profile;
  @override
  final AttendanceSummaryModel statistics;
  final List<TodayClassModel> _todayClasses;
  @override
  List<TodayClassModel> get todayClasses {
    if (_todayClasses is EqualUnmodifiableListView) return _todayClasses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_todayClasses);
  }

  final List<RecentAttendanceModel> _recentAttendance;
  @override
  List<RecentAttendanceModel> get recentAttendance {
    if (_recentAttendance is EqualUnmodifiableListView)
      return _recentAttendance;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recentAttendance);
  }

  @override
  final ActiveQRSessionModel? activeSession;
  final List<UpcomingClassModel> _upcomingClasses;
  @override
  List<UpcomingClassModel> get upcomingClasses {
    if (_upcomingClasses is EqualUnmodifiableListView) return _upcomingClasses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_upcomingClasses);
  }

  @override
  final AcademicInfoModel academicInfo;
  final List<NotificationModel> _notifications;
  @override
  List<NotificationModel> get notifications {
    if (_notifications is EqualUnmodifiableListView) return _notifications;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_notifications);
  }

  @override
  final int unreadNotificationCount;
  @override
  final DashboardStatisticsModel dashboardStats;
  final List<QuickActionModel> _quickActions;
  @override
  List<QuickActionModel> get quickActions {
    if (_quickActions is EqualUnmodifiableListView) return _quickActions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_quickActions);
  }

  @override
  String toString() {
    return 'StudentDashboardModel(profile: $profile, statistics: $statistics, todayClasses: $todayClasses, recentAttendance: $recentAttendance, activeSession: $activeSession, upcomingClasses: $upcomingClasses, academicInfo: $academicInfo, notifications: $notifications, unreadNotificationCount: $unreadNotificationCount, dashboardStats: $dashboardStats, quickActions: $quickActions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StudentDashboardModelImpl &&
            (identical(other.profile, profile) || other.profile == profile) &&
            (identical(other.statistics, statistics) ||
                other.statistics == statistics) &&
            const DeepCollectionEquality().equals(
              other._todayClasses,
              _todayClasses,
            ) &&
            const DeepCollectionEquality().equals(
              other._recentAttendance,
              _recentAttendance,
            ) &&
            (identical(other.activeSession, activeSession) ||
                other.activeSession == activeSession) &&
            const DeepCollectionEquality().equals(
              other._upcomingClasses,
              _upcomingClasses,
            ) &&
            (identical(other.academicInfo, academicInfo) ||
                other.academicInfo == academicInfo) &&
            const DeepCollectionEquality().equals(
              other._notifications,
              _notifications,
            ) &&
            (identical(
                  other.unreadNotificationCount,
                  unreadNotificationCount,
                ) ||
                other.unreadNotificationCount == unreadNotificationCount) &&
            (identical(other.dashboardStats, dashboardStats) ||
                other.dashboardStats == dashboardStats) &&
            const DeepCollectionEquality().equals(
              other._quickActions,
              _quickActions,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    profile,
    statistics,
    const DeepCollectionEquality().hash(_todayClasses),
    const DeepCollectionEquality().hash(_recentAttendance),
    activeSession,
    const DeepCollectionEquality().hash(_upcomingClasses),
    academicInfo,
    const DeepCollectionEquality().hash(_notifications),
    unreadNotificationCount,
    dashboardStats,
    const DeepCollectionEquality().hash(_quickActions),
  );

  /// Create a copy of StudentDashboardModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StudentDashboardModelImplCopyWith<_$StudentDashboardModelImpl>
  get copyWith =>
      __$$StudentDashboardModelImplCopyWithImpl<_$StudentDashboardModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$StudentDashboardModelImplToJson(this);
  }
}

abstract class _StudentDashboardModel implements StudentDashboardModel {
  const factory _StudentDashboardModel({
    required final StudentInfoModel profile,
    required final AttendanceSummaryModel statistics,
    required final List<TodayClassModel> todayClasses,
    required final List<RecentAttendanceModel> recentAttendance,
    final ActiveQRSessionModel? activeSession,
    required final List<UpcomingClassModel> upcomingClasses,
    required final AcademicInfoModel academicInfo,
    required final List<NotificationModel> notifications,
    required final int unreadNotificationCount,
    required final DashboardStatisticsModel dashboardStats,
    required final List<QuickActionModel> quickActions,
  }) = _$StudentDashboardModelImpl;

  factory _StudentDashboardModel.fromJson(Map<String, dynamic> json) =
      _$StudentDashboardModelImpl.fromJson;

  @override
  StudentInfoModel get profile;
  @override
  AttendanceSummaryModel get statistics;
  @override
  List<TodayClassModel> get todayClasses;
  @override
  List<RecentAttendanceModel> get recentAttendance;
  @override
  ActiveQRSessionModel? get activeSession;
  @override
  List<UpcomingClassModel> get upcomingClasses;
  @override
  AcademicInfoModel get academicInfo;
  @override
  List<NotificationModel> get notifications;
  @override
  int get unreadNotificationCount;
  @override
  DashboardStatisticsModel get dashboardStats;
  @override
  List<QuickActionModel> get quickActions;

  /// Create a copy of StudentDashboardModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StudentDashboardModelImplCopyWith<_$StudentDashboardModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
