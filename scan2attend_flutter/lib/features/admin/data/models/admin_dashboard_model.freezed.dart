// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_dashboard_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AdminInfoModel _$AdminInfoModelFromJson(Map<String, dynamic> json) {
  return _AdminInfoModel.fromJson(json);
}

/// @nodoc
mixin _$AdminInfoModel {
  String get adminName => throw _privateConstructorUsedError;
  String get role => throw _privateConstructorUsedError;
  String get department => throw _privateConstructorUsedError;
  String? get profilePhoto => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;

  /// Serializes this AdminInfoModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminInfoModelCopyWith<AdminInfoModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminInfoModelCopyWith<$Res> {
  factory $AdminInfoModelCopyWith(
    AdminInfoModel value,
    $Res Function(AdminInfoModel) then,
  ) = _$AdminInfoModelCopyWithImpl<$Res, AdminInfoModel>;
  @useResult
  $Res call({
    String adminName,
    String role,
    String department,
    String? profilePhoto,
    String email,
    String? phone,
  });
}

/// @nodoc
class _$AdminInfoModelCopyWithImpl<$Res, $Val extends AdminInfoModel>
    implements $AdminInfoModelCopyWith<$Res> {
  _$AdminInfoModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? adminName = null,
    Object? role = null,
    Object? department = null,
    Object? profilePhoto = freezed,
    Object? email = null,
    Object? phone = freezed,
  }) {
    return _then(
      _value.copyWith(
            adminName: null == adminName
                ? _value.adminName
                : adminName // ignore: cast_nullable_to_non_nullable
                      as String,
            role: null == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as String,
            department: null == department
                ? _value.department
                : department // ignore: cast_nullable_to_non_nullable
                      as String,
            profilePhoto: freezed == profilePhoto
                ? _value.profilePhoto
                : profilePhoto // ignore: cast_nullable_to_non_nullable
                      as String?,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            phone: freezed == phone
                ? _value.phone
                : phone // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdminInfoModelImplCopyWith<$Res>
    implements $AdminInfoModelCopyWith<$Res> {
  factory _$$AdminInfoModelImplCopyWith(
    _$AdminInfoModelImpl value,
    $Res Function(_$AdminInfoModelImpl) then,
  ) = __$$AdminInfoModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String adminName,
    String role,
    String department,
    String? profilePhoto,
    String email,
    String? phone,
  });
}

/// @nodoc
class __$$AdminInfoModelImplCopyWithImpl<$Res>
    extends _$AdminInfoModelCopyWithImpl<$Res, _$AdminInfoModelImpl>
    implements _$$AdminInfoModelImplCopyWith<$Res> {
  __$$AdminInfoModelImplCopyWithImpl(
    _$AdminInfoModelImpl _value,
    $Res Function(_$AdminInfoModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? adminName = null,
    Object? role = null,
    Object? department = null,
    Object? profilePhoto = freezed,
    Object? email = null,
    Object? phone = freezed,
  }) {
    return _then(
      _$AdminInfoModelImpl(
        adminName: null == adminName
            ? _value.adminName
            : adminName // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String,
        department: null == department
            ? _value.department
            : department // ignore: cast_nullable_to_non_nullable
                  as String,
        profilePhoto: freezed == profilePhoto
            ? _value.profilePhoto
            : profilePhoto // ignore: cast_nullable_to_non_nullable
                  as String?,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        phone: freezed == phone
            ? _value.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminInfoModelImpl implements _AdminInfoModel {
  const _$AdminInfoModelImpl({
    required this.adminName,
    required this.role,
    required this.department,
    this.profilePhoto,
    required this.email,
    this.phone,
  });

  factory _$AdminInfoModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminInfoModelImplFromJson(json);

  @override
  final String adminName;
  @override
  final String role;
  @override
  final String department;
  @override
  final String? profilePhoto;
  @override
  final String email;
  @override
  final String? phone;

  @override
  String toString() {
    return 'AdminInfoModel(adminName: $adminName, role: $role, department: $department, profilePhoto: $profilePhoto, email: $email, phone: $phone)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminInfoModelImpl &&
            (identical(other.adminName, adminName) ||
                other.adminName == adminName) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.department, department) ||
                other.department == department) &&
            (identical(other.profilePhoto, profilePhoto) ||
                other.profilePhoto == profilePhoto) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.phone, phone) || other.phone == phone));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    adminName,
    role,
    department,
    profilePhoto,
    email,
    phone,
  );

  /// Create a copy of AdminInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminInfoModelImplCopyWith<_$AdminInfoModelImpl> get copyWith =>
      __$$AdminInfoModelImplCopyWithImpl<_$AdminInfoModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminInfoModelImplToJson(this);
  }
}

abstract class _AdminInfoModel implements AdminInfoModel {
  const factory _AdminInfoModel({
    required final String adminName,
    required final String role,
    required final String department,
    final String? profilePhoto,
    required final String email,
    final String? phone,
  }) = _$AdminInfoModelImpl;

  factory _AdminInfoModel.fromJson(Map<String, dynamic> json) =
      _$AdminInfoModelImpl.fromJson;

  @override
  String get adminName;
  @override
  String get role;
  @override
  String get department;
  @override
  String? get profilePhoto;
  @override
  String get email;
  @override
  String? get phone;

  /// Create a copy of AdminInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminInfoModelImplCopyWith<_$AdminInfoModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AdminSummaryCardModel _$AdminSummaryCardModelFromJson(
  Map<String, dynamic> json,
) {
  return _AdminSummaryCardModel.fromJson(json);
}

/// @nodoc
mixin _$AdminSummaryCardModel {
  String get title => throw _privateConstructorUsedError;
  int get count => throw _privateConstructorUsedError;
  String get icon => throw _privateConstructorUsedError;

  /// Serializes this AdminSummaryCardModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminSummaryCardModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminSummaryCardModelCopyWith<AdminSummaryCardModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminSummaryCardModelCopyWith<$Res> {
  factory $AdminSummaryCardModelCopyWith(
    AdminSummaryCardModel value,
    $Res Function(AdminSummaryCardModel) then,
  ) = _$AdminSummaryCardModelCopyWithImpl<$Res, AdminSummaryCardModel>;
  @useResult
  $Res call({String title, int count, String icon});
}

/// @nodoc
class _$AdminSummaryCardModelCopyWithImpl<
  $Res,
  $Val extends AdminSummaryCardModel
>
    implements $AdminSummaryCardModelCopyWith<$Res> {
  _$AdminSummaryCardModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminSummaryCardModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? title = null, Object? count = null, Object? icon = null}) {
    return _then(
      _value.copyWith(
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            count: null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as int,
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
abstract class _$$AdminSummaryCardModelImplCopyWith<$Res>
    implements $AdminSummaryCardModelCopyWith<$Res> {
  factory _$$AdminSummaryCardModelImplCopyWith(
    _$AdminSummaryCardModelImpl value,
    $Res Function(_$AdminSummaryCardModelImpl) then,
  ) = __$$AdminSummaryCardModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String title, int count, String icon});
}

/// @nodoc
class __$$AdminSummaryCardModelImplCopyWithImpl<$Res>
    extends
        _$AdminSummaryCardModelCopyWithImpl<$Res, _$AdminSummaryCardModelImpl>
    implements _$$AdminSummaryCardModelImplCopyWith<$Res> {
  __$$AdminSummaryCardModelImplCopyWithImpl(
    _$AdminSummaryCardModelImpl _value,
    $Res Function(_$AdminSummaryCardModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminSummaryCardModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? title = null, Object? count = null, Object? icon = null}) {
    return _then(
      _$AdminSummaryCardModelImpl(
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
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
class _$AdminSummaryCardModelImpl implements _AdminSummaryCardModel {
  const _$AdminSummaryCardModelImpl({
    required this.title,
    required this.count,
    required this.icon,
  });

  factory _$AdminSummaryCardModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminSummaryCardModelImplFromJson(json);

  @override
  final String title;
  @override
  final int count;
  @override
  final String icon;

  @override
  String toString() {
    return 'AdminSummaryCardModel(title: $title, count: $count, icon: $icon)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminSummaryCardModelImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.icon, icon) || other.icon == icon));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, title, count, icon);

  /// Create a copy of AdminSummaryCardModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminSummaryCardModelImplCopyWith<_$AdminSummaryCardModelImpl>
  get copyWith =>
      __$$AdminSummaryCardModelImplCopyWithImpl<_$AdminSummaryCardModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminSummaryCardModelImplToJson(this);
  }
}

abstract class _AdminSummaryCardModel implements AdminSummaryCardModel {
  const factory _AdminSummaryCardModel({
    required final String title,
    required final int count,
    required final String icon,
  }) = _$AdminSummaryCardModelImpl;

  factory _AdminSummaryCardModel.fromJson(Map<String, dynamic> json) =
      _$AdminSummaryCardModelImpl.fromJson;

  @override
  String get title;
  @override
  int get count;
  @override
  String get icon;

  /// Create a copy of AdminSummaryCardModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminSummaryCardModelImplCopyWith<_$AdminSummaryCardModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

AdminAttendanceSummaryModel _$AdminAttendanceSummaryModelFromJson(
  Map<String, dynamic> json,
) {
  return _AdminAttendanceSummaryModel.fromJson(json);
}

/// @nodoc
mixin _$AdminAttendanceSummaryModel {
  int get studentsPresent => throw _privateConstructorUsedError;
  int get studentsAbsent => throw _privateConstructorUsedError;
  int get lateEntries => throw _privateConstructorUsedError;
  double get attendancePercentage => throw _privateConstructorUsedError;
  int get activeSessions => throw _privateConstructorUsedError;
  int get completedSessions => throw _privateConstructorUsedError;

  /// Serializes this AdminAttendanceSummaryModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminAttendanceSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminAttendanceSummaryModelCopyWith<AdminAttendanceSummaryModel>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminAttendanceSummaryModelCopyWith<$Res> {
  factory $AdminAttendanceSummaryModelCopyWith(
    AdminAttendanceSummaryModel value,
    $Res Function(AdminAttendanceSummaryModel) then,
  ) =
      _$AdminAttendanceSummaryModelCopyWithImpl<
        $Res,
        AdminAttendanceSummaryModel
      >;
  @useResult
  $Res call({
    int studentsPresent,
    int studentsAbsent,
    int lateEntries,
    double attendancePercentage,
    int activeSessions,
    int completedSessions,
  });
}

/// @nodoc
class _$AdminAttendanceSummaryModelCopyWithImpl<
  $Res,
  $Val extends AdminAttendanceSummaryModel
>
    implements $AdminAttendanceSummaryModelCopyWith<$Res> {
  _$AdminAttendanceSummaryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminAttendanceSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? studentsPresent = null,
    Object? studentsAbsent = null,
    Object? lateEntries = null,
    Object? attendancePercentage = null,
    Object? activeSessions = null,
    Object? completedSessions = null,
  }) {
    return _then(
      _value.copyWith(
            studentsPresent: null == studentsPresent
                ? _value.studentsPresent
                : studentsPresent // ignore: cast_nullable_to_non_nullable
                      as int,
            studentsAbsent: null == studentsAbsent
                ? _value.studentsAbsent
                : studentsAbsent // ignore: cast_nullable_to_non_nullable
                      as int,
            lateEntries: null == lateEntries
                ? _value.lateEntries
                : lateEntries // ignore: cast_nullable_to_non_nullable
                      as int,
            attendancePercentage: null == attendancePercentage
                ? _value.attendancePercentage
                : attendancePercentage // ignore: cast_nullable_to_non_nullable
                      as double,
            activeSessions: null == activeSessions
                ? _value.activeSessions
                : activeSessions // ignore: cast_nullable_to_non_nullable
                      as int,
            completedSessions: null == completedSessions
                ? _value.completedSessions
                : completedSessions // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdminAttendanceSummaryModelImplCopyWith<$Res>
    implements $AdminAttendanceSummaryModelCopyWith<$Res> {
  factory _$$AdminAttendanceSummaryModelImplCopyWith(
    _$AdminAttendanceSummaryModelImpl value,
    $Res Function(_$AdminAttendanceSummaryModelImpl) then,
  ) = __$$AdminAttendanceSummaryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int studentsPresent,
    int studentsAbsent,
    int lateEntries,
    double attendancePercentage,
    int activeSessions,
    int completedSessions,
  });
}

/// @nodoc
class __$$AdminAttendanceSummaryModelImplCopyWithImpl<$Res>
    extends
        _$AdminAttendanceSummaryModelCopyWithImpl<
          $Res,
          _$AdminAttendanceSummaryModelImpl
        >
    implements _$$AdminAttendanceSummaryModelImplCopyWith<$Res> {
  __$$AdminAttendanceSummaryModelImplCopyWithImpl(
    _$AdminAttendanceSummaryModelImpl _value,
    $Res Function(_$AdminAttendanceSummaryModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminAttendanceSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? studentsPresent = null,
    Object? studentsAbsent = null,
    Object? lateEntries = null,
    Object? attendancePercentage = null,
    Object? activeSessions = null,
    Object? completedSessions = null,
  }) {
    return _then(
      _$AdminAttendanceSummaryModelImpl(
        studentsPresent: null == studentsPresent
            ? _value.studentsPresent
            : studentsPresent // ignore: cast_nullable_to_non_nullable
                  as int,
        studentsAbsent: null == studentsAbsent
            ? _value.studentsAbsent
            : studentsAbsent // ignore: cast_nullable_to_non_nullable
                  as int,
        lateEntries: null == lateEntries
            ? _value.lateEntries
            : lateEntries // ignore: cast_nullable_to_non_nullable
                  as int,
        attendancePercentage: null == attendancePercentage
            ? _value.attendancePercentage
            : attendancePercentage // ignore: cast_nullable_to_non_nullable
                  as double,
        activeSessions: null == activeSessions
            ? _value.activeSessions
            : activeSessions // ignore: cast_nullable_to_non_nullable
                  as int,
        completedSessions: null == completedSessions
            ? _value.completedSessions
            : completedSessions // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminAttendanceSummaryModelImpl
    implements _AdminAttendanceSummaryModel {
  const _$AdminAttendanceSummaryModelImpl({
    required this.studentsPresent,
    required this.studentsAbsent,
    required this.lateEntries,
    required this.attendancePercentage,
    required this.activeSessions,
    required this.completedSessions,
  });

  factory _$AdminAttendanceSummaryModelImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$AdminAttendanceSummaryModelImplFromJson(json);

  @override
  final int studentsPresent;
  @override
  final int studentsAbsent;
  @override
  final int lateEntries;
  @override
  final double attendancePercentage;
  @override
  final int activeSessions;
  @override
  final int completedSessions;

  @override
  String toString() {
    return 'AdminAttendanceSummaryModel(studentsPresent: $studentsPresent, studentsAbsent: $studentsAbsent, lateEntries: $lateEntries, attendancePercentage: $attendancePercentage, activeSessions: $activeSessions, completedSessions: $completedSessions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminAttendanceSummaryModelImpl &&
            (identical(other.studentsPresent, studentsPresent) ||
                other.studentsPresent == studentsPresent) &&
            (identical(other.studentsAbsent, studentsAbsent) ||
                other.studentsAbsent == studentsAbsent) &&
            (identical(other.lateEntries, lateEntries) ||
                other.lateEntries == lateEntries) &&
            (identical(other.attendancePercentage, attendancePercentage) ||
                other.attendancePercentage == attendancePercentage) &&
            (identical(other.activeSessions, activeSessions) ||
                other.activeSessions == activeSessions) &&
            (identical(other.completedSessions, completedSessions) ||
                other.completedSessions == completedSessions));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    studentsPresent,
    studentsAbsent,
    lateEntries,
    attendancePercentage,
    activeSessions,
    completedSessions,
  );

  /// Create a copy of AdminAttendanceSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminAttendanceSummaryModelImplCopyWith<_$AdminAttendanceSummaryModelImpl>
  get copyWith =>
      __$$AdminAttendanceSummaryModelImplCopyWithImpl<
        _$AdminAttendanceSummaryModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminAttendanceSummaryModelImplToJson(this);
  }
}

abstract class _AdminAttendanceSummaryModel
    implements AdminAttendanceSummaryModel {
  const factory _AdminAttendanceSummaryModel({
    required final int studentsPresent,
    required final int studentsAbsent,
    required final int lateEntries,
    required final double attendancePercentage,
    required final int activeSessions,
    required final int completedSessions,
  }) = _$AdminAttendanceSummaryModelImpl;

  factory _AdminAttendanceSummaryModel.fromJson(Map<String, dynamic> json) =
      _$AdminAttendanceSummaryModelImpl.fromJson;

  @override
  int get studentsPresent;
  @override
  int get studentsAbsent;
  @override
  int get lateEntries;
  @override
  double get attendancePercentage;
  @override
  int get activeSessions;
  @override
  int get completedSessions;

  /// Create a copy of AdminAttendanceSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminAttendanceSummaryModelImplCopyWith<_$AdminAttendanceSummaryModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

AdminActiveQRSessionModel _$AdminActiveQRSessionModelFromJson(
  Map<String, dynamic> json,
) {
  return _AdminActiveQRSessionModel.fromJson(json);
}

/// @nodoc
mixin _$AdminActiveQRSessionModel {
  int get sessionId => throw _privateConstructorUsedError;
  String get faculty => throw _privateConstructorUsedError;
  String get subject => throw _privateConstructorUsedError;
  String get department => throw _privateConstructorUsedError;
  String get expiryTime => throw _privateConstructorUsedError;

  /// Serializes this AdminActiveQRSessionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminActiveQRSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminActiveQRSessionModelCopyWith<AdminActiveQRSessionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminActiveQRSessionModelCopyWith<$Res> {
  factory $AdminActiveQRSessionModelCopyWith(
    AdminActiveQRSessionModel value,
    $Res Function(AdminActiveQRSessionModel) then,
  ) = _$AdminActiveQRSessionModelCopyWithImpl<$Res, AdminActiveQRSessionModel>;
  @useResult
  $Res call({
    int sessionId,
    String faculty,
    String subject,
    String department,
    String expiryTime,
  });
}

/// @nodoc
class _$AdminActiveQRSessionModelCopyWithImpl<
  $Res,
  $Val extends AdminActiveQRSessionModel
>
    implements $AdminActiveQRSessionModelCopyWith<$Res> {
  _$AdminActiveQRSessionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminActiveQRSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? faculty = null,
    Object? subject = null,
    Object? department = null,
    Object? expiryTime = null,
  }) {
    return _then(
      _value.copyWith(
            sessionId: null == sessionId
                ? _value.sessionId
                : sessionId // ignore: cast_nullable_to_non_nullable
                      as int,
            faculty: null == faculty
                ? _value.faculty
                : faculty // ignore: cast_nullable_to_non_nullable
                      as String,
            subject: null == subject
                ? _value.subject
                : subject // ignore: cast_nullable_to_non_nullable
                      as String,
            department: null == department
                ? _value.department
                : department // ignore: cast_nullable_to_non_nullable
                      as String,
            expiryTime: null == expiryTime
                ? _value.expiryTime
                : expiryTime // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdminActiveQRSessionModelImplCopyWith<$Res>
    implements $AdminActiveQRSessionModelCopyWith<$Res> {
  factory _$$AdminActiveQRSessionModelImplCopyWith(
    _$AdminActiveQRSessionModelImpl value,
    $Res Function(_$AdminActiveQRSessionModelImpl) then,
  ) = __$$AdminActiveQRSessionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int sessionId,
    String faculty,
    String subject,
    String department,
    String expiryTime,
  });
}

/// @nodoc
class __$$AdminActiveQRSessionModelImplCopyWithImpl<$Res>
    extends
        _$AdminActiveQRSessionModelCopyWithImpl<
          $Res,
          _$AdminActiveQRSessionModelImpl
        >
    implements _$$AdminActiveQRSessionModelImplCopyWith<$Res> {
  __$$AdminActiveQRSessionModelImplCopyWithImpl(
    _$AdminActiveQRSessionModelImpl _value,
    $Res Function(_$AdminActiveQRSessionModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminActiveQRSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? faculty = null,
    Object? subject = null,
    Object? department = null,
    Object? expiryTime = null,
  }) {
    return _then(
      _$AdminActiveQRSessionModelImpl(
        sessionId: null == sessionId
            ? _value.sessionId
            : sessionId // ignore: cast_nullable_to_non_nullable
                  as int,
        faculty: null == faculty
            ? _value.faculty
            : faculty // ignore: cast_nullable_to_non_nullable
                  as String,
        subject: null == subject
            ? _value.subject
            : subject // ignore: cast_nullable_to_non_nullable
                  as String,
        department: null == department
            ? _value.department
            : department // ignore: cast_nullable_to_non_nullable
                  as String,
        expiryTime: null == expiryTime
            ? _value.expiryTime
            : expiryTime // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminActiveQRSessionModelImpl implements _AdminActiveQRSessionModel {
  const _$AdminActiveQRSessionModelImpl({
    required this.sessionId,
    required this.faculty,
    required this.subject,
    required this.department,
    required this.expiryTime,
  });

  factory _$AdminActiveQRSessionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminActiveQRSessionModelImplFromJson(json);

  @override
  final int sessionId;
  @override
  final String faculty;
  @override
  final String subject;
  @override
  final String department;
  @override
  final String expiryTime;

  @override
  String toString() {
    return 'AdminActiveQRSessionModel(sessionId: $sessionId, faculty: $faculty, subject: $subject, department: $department, expiryTime: $expiryTime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminActiveQRSessionModelImpl &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            (identical(other.faculty, faculty) || other.faculty == faculty) &&
            (identical(other.subject, subject) || other.subject == subject) &&
            (identical(other.department, department) ||
                other.department == department) &&
            (identical(other.expiryTime, expiryTime) ||
                other.expiryTime == expiryTime));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    sessionId,
    faculty,
    subject,
    department,
    expiryTime,
  );

  /// Create a copy of AdminActiveQRSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminActiveQRSessionModelImplCopyWith<_$AdminActiveQRSessionModelImpl>
  get copyWith =>
      __$$AdminActiveQRSessionModelImplCopyWithImpl<
        _$AdminActiveQRSessionModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminActiveQRSessionModelImplToJson(this);
  }
}

abstract class _AdminActiveQRSessionModel implements AdminActiveQRSessionModel {
  const factory _AdminActiveQRSessionModel({
    required final int sessionId,
    required final String faculty,
    required final String subject,
    required final String department,
    required final String expiryTime,
  }) = _$AdminActiveQRSessionModelImpl;

  factory _AdminActiveQRSessionModel.fromJson(Map<String, dynamic> json) =
      _$AdminActiveQRSessionModelImpl.fromJson;

  @override
  int get sessionId;
  @override
  String get faculty;
  @override
  String get subject;
  @override
  String get department;
  @override
  String get expiryTime;

  /// Create a copy of AdminActiveQRSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminActiveQRSessionModelImplCopyWith<_$AdminActiveQRSessionModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

AdminDepartmentStatisticsModel _$AdminDepartmentStatisticsModelFromJson(
  Map<String, dynamic> json,
) {
  return _AdminDepartmentStatisticsModel.fromJson(json);
}

/// @nodoc
mixin _$AdminDepartmentStatisticsModel {
  String get departmentName => throw _privateConstructorUsedError;
  int get studentCount => throw _privateConstructorUsedError;
  int get facultyCount => throw _privateConstructorUsedError;
  double get attendancePercentage => throw _privateConstructorUsedError;
  int get activeSessions => throw _privateConstructorUsedError;
  int get lowAttendanceStudentsCount => throw _privateConstructorUsedError;
  int get completedSessionsToday => throw _privateConstructorUsedError;

  /// Serializes this AdminDepartmentStatisticsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminDepartmentStatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminDepartmentStatisticsModelCopyWith<AdminDepartmentStatisticsModel>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminDepartmentStatisticsModelCopyWith<$Res> {
  factory $AdminDepartmentStatisticsModelCopyWith(
    AdminDepartmentStatisticsModel value,
    $Res Function(AdminDepartmentStatisticsModel) then,
  ) =
      _$AdminDepartmentStatisticsModelCopyWithImpl<
        $Res,
        AdminDepartmentStatisticsModel
      >;
  @useResult
  $Res call({
    String departmentName,
    int studentCount,
    int facultyCount,
    double attendancePercentage,
    int activeSessions,
    int lowAttendanceStudentsCount,
    int completedSessionsToday,
  });
}

/// @nodoc
class _$AdminDepartmentStatisticsModelCopyWithImpl<
  $Res,
  $Val extends AdminDepartmentStatisticsModel
>
    implements $AdminDepartmentStatisticsModelCopyWith<$Res> {
  _$AdminDepartmentStatisticsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminDepartmentStatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? departmentName = null,
    Object? studentCount = null,
    Object? facultyCount = null,
    Object? attendancePercentage = null,
    Object? activeSessions = null,
    Object? lowAttendanceStudentsCount = null,
    Object? completedSessionsToday = null,
  }) {
    return _then(
      _value.copyWith(
            departmentName: null == departmentName
                ? _value.departmentName
                : departmentName // ignore: cast_nullable_to_non_nullable
                      as String,
            studentCount: null == studentCount
                ? _value.studentCount
                : studentCount // ignore: cast_nullable_to_non_nullable
                      as int,
            facultyCount: null == facultyCount
                ? _value.facultyCount
                : facultyCount // ignore: cast_nullable_to_non_nullable
                      as int,
            attendancePercentage: null == attendancePercentage
                ? _value.attendancePercentage
                : attendancePercentage // ignore: cast_nullable_to_non_nullable
                      as double,
            activeSessions: null == activeSessions
                ? _value.activeSessions
                : activeSessions // ignore: cast_nullable_to_non_nullable
                      as int,
            lowAttendanceStudentsCount: null == lowAttendanceStudentsCount
                ? _value.lowAttendanceStudentsCount
                : lowAttendanceStudentsCount // ignore: cast_nullable_to_non_nullable
                      as int,
            completedSessionsToday: null == completedSessionsToday
                ? _value.completedSessionsToday
                : completedSessionsToday // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdminDepartmentStatisticsModelImplCopyWith<$Res>
    implements $AdminDepartmentStatisticsModelCopyWith<$Res> {
  factory _$$AdminDepartmentStatisticsModelImplCopyWith(
    _$AdminDepartmentStatisticsModelImpl value,
    $Res Function(_$AdminDepartmentStatisticsModelImpl) then,
  ) = __$$AdminDepartmentStatisticsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String departmentName,
    int studentCount,
    int facultyCount,
    double attendancePercentage,
    int activeSessions,
    int lowAttendanceStudentsCount,
    int completedSessionsToday,
  });
}

/// @nodoc
class __$$AdminDepartmentStatisticsModelImplCopyWithImpl<$Res>
    extends
        _$AdminDepartmentStatisticsModelCopyWithImpl<
          $Res,
          _$AdminDepartmentStatisticsModelImpl
        >
    implements _$$AdminDepartmentStatisticsModelImplCopyWith<$Res> {
  __$$AdminDepartmentStatisticsModelImplCopyWithImpl(
    _$AdminDepartmentStatisticsModelImpl _value,
    $Res Function(_$AdminDepartmentStatisticsModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminDepartmentStatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? departmentName = null,
    Object? studentCount = null,
    Object? facultyCount = null,
    Object? attendancePercentage = null,
    Object? activeSessions = null,
    Object? lowAttendanceStudentsCount = null,
    Object? completedSessionsToday = null,
  }) {
    return _then(
      _$AdminDepartmentStatisticsModelImpl(
        departmentName: null == departmentName
            ? _value.departmentName
            : departmentName // ignore: cast_nullable_to_non_nullable
                  as String,
        studentCount: null == studentCount
            ? _value.studentCount
            : studentCount // ignore: cast_nullable_to_non_nullable
                  as int,
        facultyCount: null == facultyCount
            ? _value.facultyCount
            : facultyCount // ignore: cast_nullable_to_non_nullable
                  as int,
        attendancePercentage: null == attendancePercentage
            ? _value.attendancePercentage
            : attendancePercentage // ignore: cast_nullable_to_non_nullable
                  as double,
        activeSessions: null == activeSessions
            ? _value.activeSessions
            : activeSessions // ignore: cast_nullable_to_non_nullable
                  as int,
        lowAttendanceStudentsCount: null == lowAttendanceStudentsCount
            ? _value.lowAttendanceStudentsCount
            : lowAttendanceStudentsCount // ignore: cast_nullable_to_non_nullable
                  as int,
        completedSessionsToday: null == completedSessionsToday
            ? _value.completedSessionsToday
            : completedSessionsToday // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminDepartmentStatisticsModelImpl
    implements _AdminDepartmentStatisticsModel {
  const _$AdminDepartmentStatisticsModelImpl({
    required this.departmentName,
    required this.studentCount,
    required this.facultyCount,
    required this.attendancePercentage,
    required this.activeSessions,
    required this.lowAttendanceStudentsCount,
    required this.completedSessionsToday,
  });

  factory _$AdminDepartmentStatisticsModelImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$AdminDepartmentStatisticsModelImplFromJson(json);

  @override
  final String departmentName;
  @override
  final int studentCount;
  @override
  final int facultyCount;
  @override
  final double attendancePercentage;
  @override
  final int activeSessions;
  @override
  final int lowAttendanceStudentsCount;
  @override
  final int completedSessionsToday;

  @override
  String toString() {
    return 'AdminDepartmentStatisticsModel(departmentName: $departmentName, studentCount: $studentCount, facultyCount: $facultyCount, attendancePercentage: $attendancePercentage, activeSessions: $activeSessions, lowAttendanceStudentsCount: $lowAttendanceStudentsCount, completedSessionsToday: $completedSessionsToday)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminDepartmentStatisticsModelImpl &&
            (identical(other.departmentName, departmentName) ||
                other.departmentName == departmentName) &&
            (identical(other.studentCount, studentCount) ||
                other.studentCount == studentCount) &&
            (identical(other.facultyCount, facultyCount) ||
                other.facultyCount == facultyCount) &&
            (identical(other.attendancePercentage, attendancePercentage) ||
                other.attendancePercentage == attendancePercentage) &&
            (identical(other.activeSessions, activeSessions) ||
                other.activeSessions == activeSessions) &&
            (identical(
                  other.lowAttendanceStudentsCount,
                  lowAttendanceStudentsCount,
                ) ||
                other.lowAttendanceStudentsCount ==
                    lowAttendanceStudentsCount) &&
            (identical(other.completedSessionsToday, completedSessionsToday) ||
                other.completedSessionsToday == completedSessionsToday));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    departmentName,
    studentCount,
    facultyCount,
    attendancePercentage,
    activeSessions,
    lowAttendanceStudentsCount,
    completedSessionsToday,
  );

  /// Create a copy of AdminDepartmentStatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminDepartmentStatisticsModelImplCopyWith<
    _$AdminDepartmentStatisticsModelImpl
  >
  get copyWith =>
      __$$AdminDepartmentStatisticsModelImplCopyWithImpl<
        _$AdminDepartmentStatisticsModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminDepartmentStatisticsModelImplToJson(this);
  }
}

abstract class _AdminDepartmentStatisticsModel
    implements AdminDepartmentStatisticsModel {
  const factory _AdminDepartmentStatisticsModel({
    required final String departmentName,
    required final int studentCount,
    required final int facultyCount,
    required final double attendancePercentage,
    required final int activeSessions,
    required final int lowAttendanceStudentsCount,
    required final int completedSessionsToday,
  }) = _$AdminDepartmentStatisticsModelImpl;

  factory _AdminDepartmentStatisticsModel.fromJson(Map<String, dynamic> json) =
      _$AdminDepartmentStatisticsModelImpl.fromJson;

  @override
  String get departmentName;
  @override
  int get studentCount;
  @override
  int get facultyCount;
  @override
  double get attendancePercentage;
  @override
  int get activeSessions;
  @override
  int get lowAttendanceStudentsCount;
  @override
  int get completedSessionsToday;

  /// Create a copy of AdminDepartmentStatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminDepartmentStatisticsModelImplCopyWith<
    _$AdminDepartmentStatisticsModelImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

AdminFacultyOverviewModel _$AdminFacultyOverviewModelFromJson(
  Map<String, dynamic> json,
) {
  return _AdminFacultyOverviewModel.fromJson(json);
}

/// @nodoc
mixin _$AdminFacultyOverviewModel {
  String get facultyName => throw _privateConstructorUsedError;
  String get department => throw _privateConstructorUsedError;
  int get todayClasses => throw _privateConstructorUsedError;
  int get attendanceSessionsConducted => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  bool get currentActiveSession => throw _privateConstructorUsedError;
  double get todayAttendancePercentage => throw _privateConstructorUsedError;
  int get classesCompleted => throw _privateConstructorUsedError;
  int get pendingSessions => throw _privateConstructorUsedError;

  /// Serializes this AdminFacultyOverviewModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminFacultyOverviewModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminFacultyOverviewModelCopyWith<AdminFacultyOverviewModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminFacultyOverviewModelCopyWith<$Res> {
  factory $AdminFacultyOverviewModelCopyWith(
    AdminFacultyOverviewModel value,
    $Res Function(AdminFacultyOverviewModel) then,
  ) = _$AdminFacultyOverviewModelCopyWithImpl<$Res, AdminFacultyOverviewModel>;
  @useResult
  $Res call({
    String facultyName,
    String department,
    int todayClasses,
    int attendanceSessionsConducted,
    String status,
    bool currentActiveSession,
    double todayAttendancePercentage,
    int classesCompleted,
    int pendingSessions,
  });
}

/// @nodoc
class _$AdminFacultyOverviewModelCopyWithImpl<
  $Res,
  $Val extends AdminFacultyOverviewModel
>
    implements $AdminFacultyOverviewModelCopyWith<$Res> {
  _$AdminFacultyOverviewModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminFacultyOverviewModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? facultyName = null,
    Object? department = null,
    Object? todayClasses = null,
    Object? attendanceSessionsConducted = null,
    Object? status = null,
    Object? currentActiveSession = null,
    Object? todayAttendancePercentage = null,
    Object? classesCompleted = null,
    Object? pendingSessions = null,
  }) {
    return _then(
      _value.copyWith(
            facultyName: null == facultyName
                ? _value.facultyName
                : facultyName // ignore: cast_nullable_to_non_nullable
                      as String,
            department: null == department
                ? _value.department
                : department // ignore: cast_nullable_to_non_nullable
                      as String,
            todayClasses: null == todayClasses
                ? _value.todayClasses
                : todayClasses // ignore: cast_nullable_to_non_nullable
                      as int,
            attendanceSessionsConducted: null == attendanceSessionsConducted
                ? _value.attendanceSessionsConducted
                : attendanceSessionsConducted // ignore: cast_nullable_to_non_nullable
                      as int,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            currentActiveSession: null == currentActiveSession
                ? _value.currentActiveSession
                : currentActiveSession // ignore: cast_nullable_to_non_nullable
                      as bool,
            todayAttendancePercentage: null == todayAttendancePercentage
                ? _value.todayAttendancePercentage
                : todayAttendancePercentage // ignore: cast_nullable_to_non_nullable
                      as double,
            classesCompleted: null == classesCompleted
                ? _value.classesCompleted
                : classesCompleted // ignore: cast_nullable_to_non_nullable
                      as int,
            pendingSessions: null == pendingSessions
                ? _value.pendingSessions
                : pendingSessions // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdminFacultyOverviewModelImplCopyWith<$Res>
    implements $AdminFacultyOverviewModelCopyWith<$Res> {
  factory _$$AdminFacultyOverviewModelImplCopyWith(
    _$AdminFacultyOverviewModelImpl value,
    $Res Function(_$AdminFacultyOverviewModelImpl) then,
  ) = __$$AdminFacultyOverviewModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String facultyName,
    String department,
    int todayClasses,
    int attendanceSessionsConducted,
    String status,
    bool currentActiveSession,
    double todayAttendancePercentage,
    int classesCompleted,
    int pendingSessions,
  });
}

/// @nodoc
class __$$AdminFacultyOverviewModelImplCopyWithImpl<$Res>
    extends
        _$AdminFacultyOverviewModelCopyWithImpl<
          $Res,
          _$AdminFacultyOverviewModelImpl
        >
    implements _$$AdminFacultyOverviewModelImplCopyWith<$Res> {
  __$$AdminFacultyOverviewModelImplCopyWithImpl(
    _$AdminFacultyOverviewModelImpl _value,
    $Res Function(_$AdminFacultyOverviewModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminFacultyOverviewModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? facultyName = null,
    Object? department = null,
    Object? todayClasses = null,
    Object? attendanceSessionsConducted = null,
    Object? status = null,
    Object? currentActiveSession = null,
    Object? todayAttendancePercentage = null,
    Object? classesCompleted = null,
    Object? pendingSessions = null,
  }) {
    return _then(
      _$AdminFacultyOverviewModelImpl(
        facultyName: null == facultyName
            ? _value.facultyName
            : facultyName // ignore: cast_nullable_to_non_nullable
                  as String,
        department: null == department
            ? _value.department
            : department // ignore: cast_nullable_to_non_nullable
                  as String,
        todayClasses: null == todayClasses
            ? _value.todayClasses
            : todayClasses // ignore: cast_nullable_to_non_nullable
                  as int,
        attendanceSessionsConducted: null == attendanceSessionsConducted
            ? _value.attendanceSessionsConducted
            : attendanceSessionsConducted // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        currentActiveSession: null == currentActiveSession
            ? _value.currentActiveSession
            : currentActiveSession // ignore: cast_nullable_to_non_nullable
                  as bool,
        todayAttendancePercentage: null == todayAttendancePercentage
            ? _value.todayAttendancePercentage
            : todayAttendancePercentage // ignore: cast_nullable_to_non_nullable
                  as double,
        classesCompleted: null == classesCompleted
            ? _value.classesCompleted
            : classesCompleted // ignore: cast_nullable_to_non_nullable
                  as int,
        pendingSessions: null == pendingSessions
            ? _value.pendingSessions
            : pendingSessions // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminFacultyOverviewModelImpl implements _AdminFacultyOverviewModel {
  const _$AdminFacultyOverviewModelImpl({
    required this.facultyName,
    required this.department,
    required this.todayClasses,
    required this.attendanceSessionsConducted,
    required this.status,
    required this.currentActiveSession,
    required this.todayAttendancePercentage,
    required this.classesCompleted,
    required this.pendingSessions,
  });

  factory _$AdminFacultyOverviewModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminFacultyOverviewModelImplFromJson(json);

  @override
  final String facultyName;
  @override
  final String department;
  @override
  final int todayClasses;
  @override
  final int attendanceSessionsConducted;
  @override
  final String status;
  @override
  final bool currentActiveSession;
  @override
  final double todayAttendancePercentage;
  @override
  final int classesCompleted;
  @override
  final int pendingSessions;

  @override
  String toString() {
    return 'AdminFacultyOverviewModel(facultyName: $facultyName, department: $department, todayClasses: $todayClasses, attendanceSessionsConducted: $attendanceSessionsConducted, status: $status, currentActiveSession: $currentActiveSession, todayAttendancePercentage: $todayAttendancePercentage, classesCompleted: $classesCompleted, pendingSessions: $pendingSessions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminFacultyOverviewModelImpl &&
            (identical(other.facultyName, facultyName) ||
                other.facultyName == facultyName) &&
            (identical(other.department, department) ||
                other.department == department) &&
            (identical(other.todayClasses, todayClasses) ||
                other.todayClasses == todayClasses) &&
            (identical(
                  other.attendanceSessionsConducted,
                  attendanceSessionsConducted,
                ) ||
                other.attendanceSessionsConducted ==
                    attendanceSessionsConducted) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.currentActiveSession, currentActiveSession) ||
                other.currentActiveSession == currentActiveSession) &&
            (identical(
                  other.todayAttendancePercentage,
                  todayAttendancePercentage,
                ) ||
                other.todayAttendancePercentage == todayAttendancePercentage) &&
            (identical(other.classesCompleted, classesCompleted) ||
                other.classesCompleted == classesCompleted) &&
            (identical(other.pendingSessions, pendingSessions) ||
                other.pendingSessions == pendingSessions));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    facultyName,
    department,
    todayClasses,
    attendanceSessionsConducted,
    status,
    currentActiveSession,
    todayAttendancePercentage,
    classesCompleted,
    pendingSessions,
  );

  /// Create a copy of AdminFacultyOverviewModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminFacultyOverviewModelImplCopyWith<_$AdminFacultyOverviewModelImpl>
  get copyWith =>
      __$$AdminFacultyOverviewModelImplCopyWithImpl<
        _$AdminFacultyOverviewModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminFacultyOverviewModelImplToJson(this);
  }
}

abstract class _AdminFacultyOverviewModel implements AdminFacultyOverviewModel {
  const factory _AdminFacultyOverviewModel({
    required final String facultyName,
    required final String department,
    required final int todayClasses,
    required final int attendanceSessionsConducted,
    required final String status,
    required final bool currentActiveSession,
    required final double todayAttendancePercentage,
    required final int classesCompleted,
    required final int pendingSessions,
  }) = _$AdminFacultyOverviewModelImpl;

  factory _AdminFacultyOverviewModel.fromJson(Map<String, dynamic> json) =
      _$AdminFacultyOverviewModelImpl.fromJson;

  @override
  String get facultyName;
  @override
  String get department;
  @override
  int get todayClasses;
  @override
  int get attendanceSessionsConducted;
  @override
  String get status;
  @override
  bool get currentActiveSession;
  @override
  double get todayAttendancePercentage;
  @override
  int get classesCompleted;
  @override
  int get pendingSessions;

  /// Create a copy of AdminFacultyOverviewModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminFacultyOverviewModelImplCopyWith<_$AdminFacultyOverviewModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

AdminStudentOverviewModel _$AdminStudentOverviewModelFromJson(
  Map<String, dynamic> json,
) {
  return _AdminStudentOverviewModel.fromJson(json);
}

/// @nodoc
mixin _$AdminStudentOverviewModel {
  int get lowAttendanceStudentsCount => throw _privateConstructorUsedError;
  int get topAttendanceStudentsCount => throw _privateConstructorUsedError;
  int get absentTodayCount => throw _privateConstructorUsedError;
  int get newRegistrationsCount => throw _privateConstructorUsedError;
  int get inactiveStudentsCount => throw _privateConstructorUsedError;
  int get studentsOnLeaveCount => throw _privateConstructorUsedError;

  /// Serializes this AdminStudentOverviewModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminStudentOverviewModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminStudentOverviewModelCopyWith<AdminStudentOverviewModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminStudentOverviewModelCopyWith<$Res> {
  factory $AdminStudentOverviewModelCopyWith(
    AdminStudentOverviewModel value,
    $Res Function(AdminStudentOverviewModel) then,
  ) = _$AdminStudentOverviewModelCopyWithImpl<$Res, AdminStudentOverviewModel>;
  @useResult
  $Res call({
    int lowAttendanceStudentsCount,
    int topAttendanceStudentsCount,
    int absentTodayCount,
    int newRegistrationsCount,
    int inactiveStudentsCount,
    int studentsOnLeaveCount,
  });
}

/// @nodoc
class _$AdminStudentOverviewModelCopyWithImpl<
  $Res,
  $Val extends AdminStudentOverviewModel
>
    implements $AdminStudentOverviewModelCopyWith<$Res> {
  _$AdminStudentOverviewModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminStudentOverviewModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lowAttendanceStudentsCount = null,
    Object? topAttendanceStudentsCount = null,
    Object? absentTodayCount = null,
    Object? newRegistrationsCount = null,
    Object? inactiveStudentsCount = null,
    Object? studentsOnLeaveCount = null,
  }) {
    return _then(
      _value.copyWith(
            lowAttendanceStudentsCount: null == lowAttendanceStudentsCount
                ? _value.lowAttendanceStudentsCount
                : lowAttendanceStudentsCount // ignore: cast_nullable_to_non_nullable
                      as int,
            topAttendanceStudentsCount: null == topAttendanceStudentsCount
                ? _value.topAttendanceStudentsCount
                : topAttendanceStudentsCount // ignore: cast_nullable_to_non_nullable
                      as int,
            absentTodayCount: null == absentTodayCount
                ? _value.absentTodayCount
                : absentTodayCount // ignore: cast_nullable_to_non_nullable
                      as int,
            newRegistrationsCount: null == newRegistrationsCount
                ? _value.newRegistrationsCount
                : newRegistrationsCount // ignore: cast_nullable_to_non_nullable
                      as int,
            inactiveStudentsCount: null == inactiveStudentsCount
                ? _value.inactiveStudentsCount
                : inactiveStudentsCount // ignore: cast_nullable_to_non_nullable
                      as int,
            studentsOnLeaveCount: null == studentsOnLeaveCount
                ? _value.studentsOnLeaveCount
                : studentsOnLeaveCount // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdminStudentOverviewModelImplCopyWith<$Res>
    implements $AdminStudentOverviewModelCopyWith<$Res> {
  factory _$$AdminStudentOverviewModelImplCopyWith(
    _$AdminStudentOverviewModelImpl value,
    $Res Function(_$AdminStudentOverviewModelImpl) then,
  ) = __$$AdminStudentOverviewModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int lowAttendanceStudentsCount,
    int topAttendanceStudentsCount,
    int absentTodayCount,
    int newRegistrationsCount,
    int inactiveStudentsCount,
    int studentsOnLeaveCount,
  });
}

/// @nodoc
class __$$AdminStudentOverviewModelImplCopyWithImpl<$Res>
    extends
        _$AdminStudentOverviewModelCopyWithImpl<
          $Res,
          _$AdminStudentOverviewModelImpl
        >
    implements _$$AdminStudentOverviewModelImplCopyWith<$Res> {
  __$$AdminStudentOverviewModelImplCopyWithImpl(
    _$AdminStudentOverviewModelImpl _value,
    $Res Function(_$AdminStudentOverviewModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminStudentOverviewModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lowAttendanceStudentsCount = null,
    Object? topAttendanceStudentsCount = null,
    Object? absentTodayCount = null,
    Object? newRegistrationsCount = null,
    Object? inactiveStudentsCount = null,
    Object? studentsOnLeaveCount = null,
  }) {
    return _then(
      _$AdminStudentOverviewModelImpl(
        lowAttendanceStudentsCount: null == lowAttendanceStudentsCount
            ? _value.lowAttendanceStudentsCount
            : lowAttendanceStudentsCount // ignore: cast_nullable_to_non_nullable
                  as int,
        topAttendanceStudentsCount: null == topAttendanceStudentsCount
            ? _value.topAttendanceStudentsCount
            : topAttendanceStudentsCount // ignore: cast_nullable_to_non_nullable
                  as int,
        absentTodayCount: null == absentTodayCount
            ? _value.absentTodayCount
            : absentTodayCount // ignore: cast_nullable_to_non_nullable
                  as int,
        newRegistrationsCount: null == newRegistrationsCount
            ? _value.newRegistrationsCount
            : newRegistrationsCount // ignore: cast_nullable_to_non_nullable
                  as int,
        inactiveStudentsCount: null == inactiveStudentsCount
            ? _value.inactiveStudentsCount
            : inactiveStudentsCount // ignore: cast_nullable_to_non_nullable
                  as int,
        studentsOnLeaveCount: null == studentsOnLeaveCount
            ? _value.studentsOnLeaveCount
            : studentsOnLeaveCount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminStudentOverviewModelImpl implements _AdminStudentOverviewModel {
  const _$AdminStudentOverviewModelImpl({
    required this.lowAttendanceStudentsCount,
    required this.topAttendanceStudentsCount,
    required this.absentTodayCount,
    required this.newRegistrationsCount,
    required this.inactiveStudentsCount,
    required this.studentsOnLeaveCount,
  });

  factory _$AdminStudentOverviewModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminStudentOverviewModelImplFromJson(json);

  @override
  final int lowAttendanceStudentsCount;
  @override
  final int topAttendanceStudentsCount;
  @override
  final int absentTodayCount;
  @override
  final int newRegistrationsCount;
  @override
  final int inactiveStudentsCount;
  @override
  final int studentsOnLeaveCount;

  @override
  String toString() {
    return 'AdminStudentOverviewModel(lowAttendanceStudentsCount: $lowAttendanceStudentsCount, topAttendanceStudentsCount: $topAttendanceStudentsCount, absentTodayCount: $absentTodayCount, newRegistrationsCount: $newRegistrationsCount, inactiveStudentsCount: $inactiveStudentsCount, studentsOnLeaveCount: $studentsOnLeaveCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminStudentOverviewModelImpl &&
            (identical(
                  other.lowAttendanceStudentsCount,
                  lowAttendanceStudentsCount,
                ) ||
                other.lowAttendanceStudentsCount ==
                    lowAttendanceStudentsCount) &&
            (identical(
                  other.topAttendanceStudentsCount,
                  topAttendanceStudentsCount,
                ) ||
                other.topAttendanceStudentsCount ==
                    topAttendanceStudentsCount) &&
            (identical(other.absentTodayCount, absentTodayCount) ||
                other.absentTodayCount == absentTodayCount) &&
            (identical(other.newRegistrationsCount, newRegistrationsCount) ||
                other.newRegistrationsCount == newRegistrationsCount) &&
            (identical(other.inactiveStudentsCount, inactiveStudentsCount) ||
                other.inactiveStudentsCount == inactiveStudentsCount) &&
            (identical(other.studentsOnLeaveCount, studentsOnLeaveCount) ||
                other.studentsOnLeaveCount == studentsOnLeaveCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    lowAttendanceStudentsCount,
    topAttendanceStudentsCount,
    absentTodayCount,
    newRegistrationsCount,
    inactiveStudentsCount,
    studentsOnLeaveCount,
  );

  /// Create a copy of AdminStudentOverviewModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminStudentOverviewModelImplCopyWith<_$AdminStudentOverviewModelImpl>
  get copyWith =>
      __$$AdminStudentOverviewModelImplCopyWithImpl<
        _$AdminStudentOverviewModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminStudentOverviewModelImplToJson(this);
  }
}

abstract class _AdminStudentOverviewModel implements AdminStudentOverviewModel {
  const factory _AdminStudentOverviewModel({
    required final int lowAttendanceStudentsCount,
    required final int topAttendanceStudentsCount,
    required final int absentTodayCount,
    required final int newRegistrationsCount,
    required final int inactiveStudentsCount,
    required final int studentsOnLeaveCount,
  }) = _$AdminStudentOverviewModelImpl;

  factory _AdminStudentOverviewModel.fromJson(Map<String, dynamic> json) =
      _$AdminStudentOverviewModelImpl.fromJson;

  @override
  int get lowAttendanceStudentsCount;
  @override
  int get topAttendanceStudentsCount;
  @override
  int get absentTodayCount;
  @override
  int get newRegistrationsCount;
  @override
  int get inactiveStudentsCount;
  @override
  int get studentsOnLeaveCount;

  /// Create a copy of AdminStudentOverviewModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminStudentOverviewModelImplCopyWith<_$AdminStudentOverviewModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

AdminRecentActivityModel _$AdminRecentActivityModelFromJson(
  Map<String, dynamic> json,
) {
  return _AdminRecentActivityModel.fromJson(json);
}

/// @nodoc
mixin _$AdminRecentActivityModel {
  String get category => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get time => throw _privateConstructorUsedError;
  String get user => throw _privateConstructorUsedError;
  String get priority => throw _privateConstructorUsedError;

  /// Serializes this AdminRecentActivityModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminRecentActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminRecentActivityModelCopyWith<AdminRecentActivityModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminRecentActivityModelCopyWith<$Res> {
  factory $AdminRecentActivityModelCopyWith(
    AdminRecentActivityModel value,
    $Res Function(AdminRecentActivityModel) then,
  ) = _$AdminRecentActivityModelCopyWithImpl<$Res, AdminRecentActivityModel>;
  @useResult
  $Res call({
    String category,
    String title,
    String description,
    String time,
    String user,
    String priority,
  });
}

/// @nodoc
class _$AdminRecentActivityModelCopyWithImpl<
  $Res,
  $Val extends AdminRecentActivityModel
>
    implements $AdminRecentActivityModelCopyWith<$Res> {
  _$AdminRecentActivityModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminRecentActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? category = null,
    Object? title = null,
    Object? description = null,
    Object? time = null,
    Object? user = null,
    Object? priority = null,
  }) {
    return _then(
      _value.copyWith(
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            time: null == time
                ? _value.time
                : time // ignore: cast_nullable_to_non_nullable
                      as String,
            user: null == user
                ? _value.user
                : user // ignore: cast_nullable_to_non_nullable
                      as String,
            priority: null == priority
                ? _value.priority
                : priority // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdminRecentActivityModelImplCopyWith<$Res>
    implements $AdminRecentActivityModelCopyWith<$Res> {
  factory _$$AdminRecentActivityModelImplCopyWith(
    _$AdminRecentActivityModelImpl value,
    $Res Function(_$AdminRecentActivityModelImpl) then,
  ) = __$$AdminRecentActivityModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String category,
    String title,
    String description,
    String time,
    String user,
    String priority,
  });
}

/// @nodoc
class __$$AdminRecentActivityModelImplCopyWithImpl<$Res>
    extends
        _$AdminRecentActivityModelCopyWithImpl<
          $Res,
          _$AdminRecentActivityModelImpl
        >
    implements _$$AdminRecentActivityModelImplCopyWith<$Res> {
  __$$AdminRecentActivityModelImplCopyWithImpl(
    _$AdminRecentActivityModelImpl _value,
    $Res Function(_$AdminRecentActivityModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminRecentActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? category = null,
    Object? title = null,
    Object? description = null,
    Object? time = null,
    Object? user = null,
    Object? priority = null,
  }) {
    return _then(
      _$AdminRecentActivityModelImpl(
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        time: null == time
            ? _value.time
            : time // ignore: cast_nullable_to_non_nullable
                  as String,
        user: null == user
            ? _value.user
            : user // ignore: cast_nullable_to_non_nullable
                  as String,
        priority: null == priority
            ? _value.priority
            : priority // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminRecentActivityModelImpl implements _AdminRecentActivityModel {
  const _$AdminRecentActivityModelImpl({
    required this.category,
    required this.title,
    required this.description,
    required this.time,
    required this.user,
    required this.priority,
  });

  factory _$AdminRecentActivityModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminRecentActivityModelImplFromJson(json);

  @override
  final String category;
  @override
  final String title;
  @override
  final String description;
  @override
  final String time;
  @override
  final String user;
  @override
  final String priority;

  @override
  String toString() {
    return 'AdminRecentActivityModel(category: $category, title: $title, description: $description, time: $time, user: $user, priority: $priority)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminRecentActivityModelImpl &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.time, time) || other.time == time) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.priority, priority) ||
                other.priority == priority));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    category,
    title,
    description,
    time,
    user,
    priority,
  );

  /// Create a copy of AdminRecentActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminRecentActivityModelImplCopyWith<_$AdminRecentActivityModelImpl>
  get copyWith =>
      __$$AdminRecentActivityModelImplCopyWithImpl<
        _$AdminRecentActivityModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminRecentActivityModelImplToJson(this);
  }
}

abstract class _AdminRecentActivityModel implements AdminRecentActivityModel {
  const factory _AdminRecentActivityModel({
    required final String category,
    required final String title,
    required final String description,
    required final String time,
    required final String user,
    required final String priority,
  }) = _$AdminRecentActivityModelImpl;

  factory _AdminRecentActivityModel.fromJson(Map<String, dynamic> json) =
      _$AdminRecentActivityModelImpl.fromJson;

  @override
  String get category;
  @override
  String get title;
  @override
  String get description;
  @override
  String get time;
  @override
  String get user;
  @override
  String get priority;

  /// Create a copy of AdminRecentActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminRecentActivityModelImplCopyWith<_$AdminRecentActivityModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

AdminNotificationModel _$AdminNotificationModelFromJson(
  Map<String, dynamic> json,
) {
  return _AdminNotificationModel.fromJson(json);
}

/// @nodoc
mixin _$AdminNotificationModel {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'read')
  bool get isRead => throw _privateConstructorUsedError;

  /// Serializes this AdminNotificationModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminNotificationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminNotificationModelCopyWith<AdminNotificationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminNotificationModelCopyWith<$Res> {
  factory $AdminNotificationModelCopyWith(
    AdminNotificationModel value,
    $Res Function(AdminNotificationModel) then,
  ) = _$AdminNotificationModelCopyWithImpl<$Res, AdminNotificationModel>;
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
class _$AdminNotificationModelCopyWithImpl<
  $Res,
  $Val extends AdminNotificationModel
>
    implements $AdminNotificationModelCopyWith<$Res> {
  _$AdminNotificationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminNotificationModel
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
abstract class _$$AdminNotificationModelImplCopyWith<$Res>
    implements $AdminNotificationModelCopyWith<$Res> {
  factory _$$AdminNotificationModelImplCopyWith(
    _$AdminNotificationModelImpl value,
    $Res Function(_$AdminNotificationModelImpl) then,
  ) = __$$AdminNotificationModelImplCopyWithImpl<$Res>;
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
class __$$AdminNotificationModelImplCopyWithImpl<$Res>
    extends
        _$AdminNotificationModelCopyWithImpl<$Res, _$AdminNotificationModelImpl>
    implements _$$AdminNotificationModelImplCopyWith<$Res> {
  __$$AdminNotificationModelImplCopyWithImpl(
    _$AdminNotificationModelImpl _value,
    $Res Function(_$AdminNotificationModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminNotificationModel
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
      _$AdminNotificationModelImpl(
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
class _$AdminNotificationModelImpl implements _AdminNotificationModel {
  const _$AdminNotificationModelImpl({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.createdAt,
    @JsonKey(name: 'read') required this.isRead,
  });

  factory _$AdminNotificationModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminNotificationModelImplFromJson(json);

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
    return 'AdminNotificationModel(id: $id, title: $title, message: $message, type: $type, createdAt: $createdAt, isRead: $isRead)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminNotificationModelImpl &&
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

  /// Create a copy of AdminNotificationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminNotificationModelImplCopyWith<_$AdminNotificationModelImpl>
  get copyWith =>
      __$$AdminNotificationModelImplCopyWithImpl<_$AdminNotificationModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminNotificationModelImplToJson(this);
  }
}

abstract class _AdminNotificationModel implements AdminNotificationModel {
  const factory _AdminNotificationModel({
    required final String id,
    required final String title,
    required final String message,
    required final String type,
    required final String createdAt,
    @JsonKey(name: 'read') required final bool isRead,
  }) = _$AdminNotificationModelImpl;

  factory _AdminNotificationModel.fromJson(Map<String, dynamic> json) =
      _$AdminNotificationModelImpl.fromJson;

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

  /// Create a copy of AdminNotificationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminNotificationModelImplCopyWith<_$AdminNotificationModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

AdminChartPointModel _$AdminChartPointModelFromJson(Map<String, dynamic> json) {
  return _AdminChartPointModel.fromJson(json);
}

/// @nodoc
mixin _$AdminChartPointModel {
  String get xLabel => throw _privateConstructorUsedError;
  double get value => throw _privateConstructorUsedError;

  /// Serializes this AdminChartPointModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminChartPointModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminChartPointModelCopyWith<AdminChartPointModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminChartPointModelCopyWith<$Res> {
  factory $AdminChartPointModelCopyWith(
    AdminChartPointModel value,
    $Res Function(AdminChartPointModel) then,
  ) = _$AdminChartPointModelCopyWithImpl<$Res, AdminChartPointModel>;
  @useResult
  $Res call({String xLabel, double value});
}

/// @nodoc
class _$AdminChartPointModelCopyWithImpl<
  $Res,
  $Val extends AdminChartPointModel
>
    implements $AdminChartPointModelCopyWith<$Res> {
  _$AdminChartPointModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminChartPointModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? xLabel = null, Object? value = null}) {
    return _then(
      _value.copyWith(
            xLabel: null == xLabel
                ? _value.xLabel
                : xLabel // ignore: cast_nullable_to_non_nullable
                      as String,
            value: null == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdminChartPointModelImplCopyWith<$Res>
    implements $AdminChartPointModelCopyWith<$Res> {
  factory _$$AdminChartPointModelImplCopyWith(
    _$AdminChartPointModelImpl value,
    $Res Function(_$AdminChartPointModelImpl) then,
  ) = __$$AdminChartPointModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String xLabel, double value});
}

/// @nodoc
class __$$AdminChartPointModelImplCopyWithImpl<$Res>
    extends _$AdminChartPointModelCopyWithImpl<$Res, _$AdminChartPointModelImpl>
    implements _$$AdminChartPointModelImplCopyWith<$Res> {
  __$$AdminChartPointModelImplCopyWithImpl(
    _$AdminChartPointModelImpl _value,
    $Res Function(_$AdminChartPointModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminChartPointModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? xLabel = null, Object? value = null}) {
    return _then(
      _$AdminChartPointModelImpl(
        xLabel: null == xLabel
            ? _value.xLabel
            : xLabel // ignore: cast_nullable_to_non_nullable
                  as String,
        value: null == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminChartPointModelImpl implements _AdminChartPointModel {
  const _$AdminChartPointModelImpl({required this.xLabel, required this.value});

  factory _$AdminChartPointModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminChartPointModelImplFromJson(json);

  @override
  final String xLabel;
  @override
  final double value;

  @override
  String toString() {
    return 'AdminChartPointModel(xLabel: $xLabel, value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminChartPointModelImpl &&
            (identical(other.xLabel, xLabel) || other.xLabel == xLabel) &&
            (identical(other.value, value) || other.value == value));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, xLabel, value);

  /// Create a copy of AdminChartPointModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminChartPointModelImplCopyWith<_$AdminChartPointModelImpl>
  get copyWith =>
      __$$AdminChartPointModelImplCopyWithImpl<_$AdminChartPointModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminChartPointModelImplToJson(this);
  }
}

abstract class _AdminChartPointModel implements AdminChartPointModel {
  const factory _AdminChartPointModel({
    required final String xLabel,
    required final double value,
  }) = _$AdminChartPointModelImpl;

  factory _AdminChartPointModel.fromJson(Map<String, dynamic> json) =
      _$AdminChartPointModelImpl.fromJson;

  @override
  String get xLabel;
  @override
  double get value;

  /// Create a copy of AdminChartPointModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminChartPointModelImplCopyWith<_$AdminChartPointModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

AdminAnalyticsModel _$AdminAnalyticsModelFromJson(Map<String, dynamic> json) {
  return _AdminAnalyticsModel.fromJson(json);
}

/// @nodoc
mixin _$AdminAnalyticsModel {
  List<AdminChartPointModel> get attendanceTrend =>
      throw _privateConstructorUsedError;
  List<AdminChartPointModel> get departmentAverages =>
      throw _privateConstructorUsedError;
  List<AdminChartPointModel> get facultyPerformance =>
      throw _privateConstructorUsedError;
  List<AdminChartPointModel> get studentPerformance =>
      throw _privateConstructorUsedError;
  List<AdminChartPointModel> get dailyAttendanceGraphData =>
      throw _privateConstructorUsedError;

  /// Serializes this AdminAnalyticsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminAnalyticsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminAnalyticsModelCopyWith<AdminAnalyticsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminAnalyticsModelCopyWith<$Res> {
  factory $AdminAnalyticsModelCopyWith(
    AdminAnalyticsModel value,
    $Res Function(AdminAnalyticsModel) then,
  ) = _$AdminAnalyticsModelCopyWithImpl<$Res, AdminAnalyticsModel>;
  @useResult
  $Res call({
    List<AdminChartPointModel> attendanceTrend,
    List<AdminChartPointModel> departmentAverages,
    List<AdminChartPointModel> facultyPerformance,
    List<AdminChartPointModel> studentPerformance,
    List<AdminChartPointModel> dailyAttendanceGraphData,
  });
}

/// @nodoc
class _$AdminAnalyticsModelCopyWithImpl<$Res, $Val extends AdminAnalyticsModel>
    implements $AdminAnalyticsModelCopyWith<$Res> {
  _$AdminAnalyticsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminAnalyticsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? attendanceTrend = null,
    Object? departmentAverages = null,
    Object? facultyPerformance = null,
    Object? studentPerformance = null,
    Object? dailyAttendanceGraphData = null,
  }) {
    return _then(
      _value.copyWith(
            attendanceTrend: null == attendanceTrend
                ? _value.attendanceTrend
                : attendanceTrend // ignore: cast_nullable_to_non_nullable
                      as List<AdminChartPointModel>,
            departmentAverages: null == departmentAverages
                ? _value.departmentAverages
                : departmentAverages // ignore: cast_nullable_to_non_nullable
                      as List<AdminChartPointModel>,
            facultyPerformance: null == facultyPerformance
                ? _value.facultyPerformance
                : facultyPerformance // ignore: cast_nullable_to_non_nullable
                      as List<AdminChartPointModel>,
            studentPerformance: null == studentPerformance
                ? _value.studentPerformance
                : studentPerformance // ignore: cast_nullable_to_non_nullable
                      as List<AdminChartPointModel>,
            dailyAttendanceGraphData: null == dailyAttendanceGraphData
                ? _value.dailyAttendanceGraphData
                : dailyAttendanceGraphData // ignore: cast_nullable_to_non_nullable
                      as List<AdminChartPointModel>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdminAnalyticsModelImplCopyWith<$Res>
    implements $AdminAnalyticsModelCopyWith<$Res> {
  factory _$$AdminAnalyticsModelImplCopyWith(
    _$AdminAnalyticsModelImpl value,
    $Res Function(_$AdminAnalyticsModelImpl) then,
  ) = __$$AdminAnalyticsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<AdminChartPointModel> attendanceTrend,
    List<AdminChartPointModel> departmentAverages,
    List<AdminChartPointModel> facultyPerformance,
    List<AdminChartPointModel> studentPerformance,
    List<AdminChartPointModel> dailyAttendanceGraphData,
  });
}

/// @nodoc
class __$$AdminAnalyticsModelImplCopyWithImpl<$Res>
    extends _$AdminAnalyticsModelCopyWithImpl<$Res, _$AdminAnalyticsModelImpl>
    implements _$$AdminAnalyticsModelImplCopyWith<$Res> {
  __$$AdminAnalyticsModelImplCopyWithImpl(
    _$AdminAnalyticsModelImpl _value,
    $Res Function(_$AdminAnalyticsModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminAnalyticsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? attendanceTrend = null,
    Object? departmentAverages = null,
    Object? facultyPerformance = null,
    Object? studentPerformance = null,
    Object? dailyAttendanceGraphData = null,
  }) {
    return _then(
      _$AdminAnalyticsModelImpl(
        attendanceTrend: null == attendanceTrend
            ? _value._attendanceTrend
            : attendanceTrend // ignore: cast_nullable_to_non_nullable
                  as List<AdminChartPointModel>,
        departmentAverages: null == departmentAverages
            ? _value._departmentAverages
            : departmentAverages // ignore: cast_nullable_to_non_nullable
                  as List<AdminChartPointModel>,
        facultyPerformance: null == facultyPerformance
            ? _value._facultyPerformance
            : facultyPerformance // ignore: cast_nullable_to_non_nullable
                  as List<AdminChartPointModel>,
        studentPerformance: null == studentPerformance
            ? _value._studentPerformance
            : studentPerformance // ignore: cast_nullable_to_non_nullable
                  as List<AdminChartPointModel>,
        dailyAttendanceGraphData: null == dailyAttendanceGraphData
            ? _value._dailyAttendanceGraphData
            : dailyAttendanceGraphData // ignore: cast_nullable_to_non_nullable
                  as List<AdminChartPointModel>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminAnalyticsModelImpl implements _AdminAnalyticsModel {
  const _$AdminAnalyticsModelImpl({
    required final List<AdminChartPointModel> attendanceTrend,
    required final List<AdminChartPointModel> departmentAverages,
    required final List<AdminChartPointModel> facultyPerformance,
    required final List<AdminChartPointModel> studentPerformance,
    required final List<AdminChartPointModel> dailyAttendanceGraphData,
  }) : _attendanceTrend = attendanceTrend,
       _departmentAverages = departmentAverages,
       _facultyPerformance = facultyPerformance,
       _studentPerformance = studentPerformance,
       _dailyAttendanceGraphData = dailyAttendanceGraphData;

  factory _$AdminAnalyticsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminAnalyticsModelImplFromJson(json);

  final List<AdminChartPointModel> _attendanceTrend;
  @override
  List<AdminChartPointModel> get attendanceTrend {
    if (_attendanceTrend is EqualUnmodifiableListView) return _attendanceTrend;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_attendanceTrend);
  }

  final List<AdminChartPointModel> _departmentAverages;
  @override
  List<AdminChartPointModel> get departmentAverages {
    if (_departmentAverages is EqualUnmodifiableListView)
      return _departmentAverages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_departmentAverages);
  }

  final List<AdminChartPointModel> _facultyPerformance;
  @override
  List<AdminChartPointModel> get facultyPerformance {
    if (_facultyPerformance is EqualUnmodifiableListView)
      return _facultyPerformance;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_facultyPerformance);
  }

  final List<AdminChartPointModel> _studentPerformance;
  @override
  List<AdminChartPointModel> get studentPerformance {
    if (_studentPerformance is EqualUnmodifiableListView)
      return _studentPerformance;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_studentPerformance);
  }

  final List<AdminChartPointModel> _dailyAttendanceGraphData;
  @override
  List<AdminChartPointModel> get dailyAttendanceGraphData {
    if (_dailyAttendanceGraphData is EqualUnmodifiableListView)
      return _dailyAttendanceGraphData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_dailyAttendanceGraphData);
  }

  @override
  String toString() {
    return 'AdminAnalyticsModel(attendanceTrend: $attendanceTrend, departmentAverages: $departmentAverages, facultyPerformance: $facultyPerformance, studentPerformance: $studentPerformance, dailyAttendanceGraphData: $dailyAttendanceGraphData)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminAnalyticsModelImpl &&
            const DeepCollectionEquality().equals(
              other._attendanceTrend,
              _attendanceTrend,
            ) &&
            const DeepCollectionEquality().equals(
              other._departmentAverages,
              _departmentAverages,
            ) &&
            const DeepCollectionEquality().equals(
              other._facultyPerformance,
              _facultyPerformance,
            ) &&
            const DeepCollectionEquality().equals(
              other._studentPerformance,
              _studentPerformance,
            ) &&
            const DeepCollectionEquality().equals(
              other._dailyAttendanceGraphData,
              _dailyAttendanceGraphData,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_attendanceTrend),
    const DeepCollectionEquality().hash(_departmentAverages),
    const DeepCollectionEquality().hash(_facultyPerformance),
    const DeepCollectionEquality().hash(_studentPerformance),
    const DeepCollectionEquality().hash(_dailyAttendanceGraphData),
  );

  /// Create a copy of AdminAnalyticsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminAnalyticsModelImplCopyWith<_$AdminAnalyticsModelImpl> get copyWith =>
      __$$AdminAnalyticsModelImplCopyWithImpl<_$AdminAnalyticsModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminAnalyticsModelImplToJson(this);
  }
}

abstract class _AdminAnalyticsModel implements AdminAnalyticsModel {
  const factory _AdminAnalyticsModel({
    required final List<AdminChartPointModel> attendanceTrend,
    required final List<AdminChartPointModel> departmentAverages,
    required final List<AdminChartPointModel> facultyPerformance,
    required final List<AdminChartPointModel> studentPerformance,
    required final List<AdminChartPointModel> dailyAttendanceGraphData,
  }) = _$AdminAnalyticsModelImpl;

  factory _AdminAnalyticsModel.fromJson(Map<String, dynamic> json) =
      _$AdminAnalyticsModelImpl.fromJson;

  @override
  List<AdminChartPointModel> get attendanceTrend;
  @override
  List<AdminChartPointModel> get departmentAverages;
  @override
  List<AdminChartPointModel> get facultyPerformance;
  @override
  List<AdminChartPointModel> get studentPerformance;
  @override
  List<AdminChartPointModel> get dailyAttendanceGraphData;

  /// Create a copy of AdminAnalyticsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminAnalyticsModelImplCopyWith<_$AdminAnalyticsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AdminQuickActionModel _$AdminQuickActionModelFromJson(
  Map<String, dynamic> json,
) {
  return _AdminQuickActionModel.fromJson(json);
}

/// @nodoc
mixin _$AdminQuickActionModel {
  int get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get icon => throw _privateConstructorUsedError;
  String get route => throw _privateConstructorUsedError;
  bool get enabled => throw _privateConstructorUsedError;

  /// Serializes this AdminQuickActionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminQuickActionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminQuickActionModelCopyWith<AdminQuickActionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminQuickActionModelCopyWith<$Res> {
  factory $AdminQuickActionModelCopyWith(
    AdminQuickActionModel value,
    $Res Function(AdminQuickActionModel) then,
  ) = _$AdminQuickActionModelCopyWithImpl<$Res, AdminQuickActionModel>;
  @useResult
  $Res call({int id, String title, String icon, String route, bool enabled});
}

/// @nodoc
class _$AdminQuickActionModelCopyWithImpl<
  $Res,
  $Val extends AdminQuickActionModel
>
    implements $AdminQuickActionModelCopyWith<$Res> {
  _$AdminQuickActionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminQuickActionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? icon = null,
    Object? route = null,
    Object? enabled = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            icon: null == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String,
            route: null == route
                ? _value.route
                : route // ignore: cast_nullable_to_non_nullable
                      as String,
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdminQuickActionModelImplCopyWith<$Res>
    implements $AdminQuickActionModelCopyWith<$Res> {
  factory _$$AdminQuickActionModelImplCopyWith(
    _$AdminQuickActionModelImpl value,
    $Res Function(_$AdminQuickActionModelImpl) then,
  ) = __$$AdminQuickActionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String title, String icon, String route, bool enabled});
}

/// @nodoc
class __$$AdminQuickActionModelImplCopyWithImpl<$Res>
    extends
        _$AdminQuickActionModelCopyWithImpl<$Res, _$AdminQuickActionModelImpl>
    implements _$$AdminQuickActionModelImplCopyWith<$Res> {
  __$$AdminQuickActionModelImplCopyWithImpl(
    _$AdminQuickActionModelImpl _value,
    $Res Function(_$AdminQuickActionModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminQuickActionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? icon = null,
    Object? route = null,
    Object? enabled = null,
  }) {
    return _then(
      _$AdminQuickActionModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        icon: null == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String,
        route: null == route
            ? _value.route
            : route // ignore: cast_nullable_to_non_nullable
                  as String,
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminQuickActionModelImpl implements _AdminQuickActionModel {
  const _$AdminQuickActionModelImpl({
    required this.id,
    required this.title,
    required this.icon,
    required this.route,
    required this.enabled,
  });

  factory _$AdminQuickActionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminQuickActionModelImplFromJson(json);

  @override
  final int id;
  @override
  final String title;
  @override
  final String icon;
  @override
  final String route;
  @override
  final bool enabled;

  @override
  String toString() {
    return 'AdminQuickActionModel(id: $id, title: $title, icon: $icon, route: $route, enabled: $enabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminQuickActionModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.route, route) || other.route == route) &&
            (identical(other.enabled, enabled) || other.enabled == enabled));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, title, icon, route, enabled);

  /// Create a copy of AdminQuickActionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminQuickActionModelImplCopyWith<_$AdminQuickActionModelImpl>
  get copyWith =>
      __$$AdminQuickActionModelImplCopyWithImpl<_$AdminQuickActionModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminQuickActionModelImplToJson(this);
  }
}

abstract class _AdminQuickActionModel implements AdminQuickActionModel {
  const factory _AdminQuickActionModel({
    required final int id,
    required final String title,
    required final String icon,
    required final String route,
    required final bool enabled,
  }) = _$AdminQuickActionModelImpl;

  factory _AdminQuickActionModel.fromJson(Map<String, dynamic> json) =
      _$AdminQuickActionModelImpl.fromJson;

  @override
  int get id;
  @override
  String get title;
  @override
  String get icon;
  @override
  String get route;
  @override
  bool get enabled;

  /// Create a copy of AdminQuickActionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminQuickActionModelImplCopyWith<_$AdminQuickActionModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

AdminSystemInfoModel _$AdminSystemInfoModelFromJson(Map<String, dynamic> json) {
  return _AdminSystemInfoModel.fromJson(json);
}

/// @nodoc
mixin _$AdminSystemInfoModel {
  String get currentAcademicYear => throw _privateConstructorUsedError;
  String get currentSemester => throw _privateConstructorUsedError;
  int get activeQrSessionsCount => throw _privateConstructorUsedError;
  bool get databaseConnectivity => throw _privateConstructorUsedError;
  String get appVersion => throw _privateConstructorUsedError;
  String get serverTime => throw _privateConstructorUsedError;
  int get totalExportsCount => throw _privateConstructorUsedError;
  int get availableReportsCount => throw _privateConstructorUsedError;
  String? get recentExportFormat => throw _privateConstructorUsedError;

  /// Serializes this AdminSystemInfoModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminSystemInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminSystemInfoModelCopyWith<AdminSystemInfoModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminSystemInfoModelCopyWith<$Res> {
  factory $AdminSystemInfoModelCopyWith(
    AdminSystemInfoModel value,
    $Res Function(AdminSystemInfoModel) then,
  ) = _$AdminSystemInfoModelCopyWithImpl<$Res, AdminSystemInfoModel>;
  @useResult
  $Res call({
    String currentAcademicYear,
    String currentSemester,
    int activeQrSessionsCount,
    bool databaseConnectivity,
    String appVersion,
    String serverTime,
    int totalExportsCount,
    int availableReportsCount,
    String? recentExportFormat,
  });
}

/// @nodoc
class _$AdminSystemInfoModelCopyWithImpl<
  $Res,
  $Val extends AdminSystemInfoModel
>
    implements $AdminSystemInfoModelCopyWith<$Res> {
  _$AdminSystemInfoModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminSystemInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentAcademicYear = null,
    Object? currentSemester = null,
    Object? activeQrSessionsCount = null,
    Object? databaseConnectivity = null,
    Object? appVersion = null,
    Object? serverTime = null,
    Object? totalExportsCount = null,
    Object? availableReportsCount = null,
    Object? recentExportFormat = freezed,
  }) {
    return _then(
      _value.copyWith(
            currentAcademicYear: null == currentAcademicYear
                ? _value.currentAcademicYear
                : currentAcademicYear // ignore: cast_nullable_to_non_nullable
                      as String,
            currentSemester: null == currentSemester
                ? _value.currentSemester
                : currentSemester // ignore: cast_nullable_to_non_nullable
                      as String,
            activeQrSessionsCount: null == activeQrSessionsCount
                ? _value.activeQrSessionsCount
                : activeQrSessionsCount // ignore: cast_nullable_to_non_nullable
                      as int,
            databaseConnectivity: null == databaseConnectivity
                ? _value.databaseConnectivity
                : databaseConnectivity // ignore: cast_nullable_to_non_nullable
                      as bool,
            appVersion: null == appVersion
                ? _value.appVersion
                : appVersion // ignore: cast_nullable_to_non_nullable
                      as String,
            serverTime: null == serverTime
                ? _value.serverTime
                : serverTime // ignore: cast_nullable_to_non_nullable
                      as String,
            totalExportsCount: null == totalExportsCount
                ? _value.totalExportsCount
                : totalExportsCount // ignore: cast_nullable_to_non_nullable
                      as int,
            availableReportsCount: null == availableReportsCount
                ? _value.availableReportsCount
                : availableReportsCount // ignore: cast_nullable_to_non_nullable
                      as int,
            recentExportFormat: freezed == recentExportFormat
                ? _value.recentExportFormat
                : recentExportFormat // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdminSystemInfoModelImplCopyWith<$Res>
    implements $AdminSystemInfoModelCopyWith<$Res> {
  factory _$$AdminSystemInfoModelImplCopyWith(
    _$AdminSystemInfoModelImpl value,
    $Res Function(_$AdminSystemInfoModelImpl) then,
  ) = __$$AdminSystemInfoModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String currentAcademicYear,
    String currentSemester,
    int activeQrSessionsCount,
    bool databaseConnectivity,
    String appVersion,
    String serverTime,
    int totalExportsCount,
    int availableReportsCount,
    String? recentExportFormat,
  });
}

/// @nodoc
class __$$AdminSystemInfoModelImplCopyWithImpl<$Res>
    extends _$AdminSystemInfoModelCopyWithImpl<$Res, _$AdminSystemInfoModelImpl>
    implements _$$AdminSystemInfoModelImplCopyWith<$Res> {
  __$$AdminSystemInfoModelImplCopyWithImpl(
    _$AdminSystemInfoModelImpl _value,
    $Res Function(_$AdminSystemInfoModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminSystemInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentAcademicYear = null,
    Object? currentSemester = null,
    Object? activeQrSessionsCount = null,
    Object? databaseConnectivity = null,
    Object? appVersion = null,
    Object? serverTime = null,
    Object? totalExportsCount = null,
    Object? availableReportsCount = null,
    Object? recentExportFormat = freezed,
  }) {
    return _then(
      _$AdminSystemInfoModelImpl(
        currentAcademicYear: null == currentAcademicYear
            ? _value.currentAcademicYear
            : currentAcademicYear // ignore: cast_nullable_to_non_nullable
                  as String,
        currentSemester: null == currentSemester
            ? _value.currentSemester
            : currentSemester // ignore: cast_nullable_to_non_nullable
                  as String,
        activeQrSessionsCount: null == activeQrSessionsCount
            ? _value.activeQrSessionsCount
            : activeQrSessionsCount // ignore: cast_nullable_to_non_nullable
                  as int,
        databaseConnectivity: null == databaseConnectivity
            ? _value.databaseConnectivity
            : databaseConnectivity // ignore: cast_nullable_to_non_nullable
                  as bool,
        appVersion: null == appVersion
            ? _value.appVersion
            : appVersion // ignore: cast_nullable_to_non_nullable
                  as String,
        serverTime: null == serverTime
            ? _value.serverTime
            : serverTime // ignore: cast_nullable_to_non_nullable
                  as String,
        totalExportsCount: null == totalExportsCount
            ? _value.totalExportsCount
            : totalExportsCount // ignore: cast_nullable_to_non_nullable
                  as int,
        availableReportsCount: null == availableReportsCount
            ? _value.availableReportsCount
            : availableReportsCount // ignore: cast_nullable_to_non_nullable
                  as int,
        recentExportFormat: freezed == recentExportFormat
            ? _value.recentExportFormat
            : recentExportFormat // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminSystemInfoModelImpl implements _AdminSystemInfoModel {
  const _$AdminSystemInfoModelImpl({
    required this.currentAcademicYear,
    required this.currentSemester,
    required this.activeQrSessionsCount,
    required this.databaseConnectivity,
    required this.appVersion,
    required this.serverTime,
    required this.totalExportsCount,
    required this.availableReportsCount,
    this.recentExportFormat,
  });

  factory _$AdminSystemInfoModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminSystemInfoModelImplFromJson(json);

  @override
  final String currentAcademicYear;
  @override
  final String currentSemester;
  @override
  final int activeQrSessionsCount;
  @override
  final bool databaseConnectivity;
  @override
  final String appVersion;
  @override
  final String serverTime;
  @override
  final int totalExportsCount;
  @override
  final int availableReportsCount;
  @override
  final String? recentExportFormat;

  @override
  String toString() {
    return 'AdminSystemInfoModel(currentAcademicYear: $currentAcademicYear, currentSemester: $currentSemester, activeQrSessionsCount: $activeQrSessionsCount, databaseConnectivity: $databaseConnectivity, appVersion: $appVersion, serverTime: $serverTime, totalExportsCount: $totalExportsCount, availableReportsCount: $availableReportsCount, recentExportFormat: $recentExportFormat)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminSystemInfoModelImpl &&
            (identical(other.currentAcademicYear, currentAcademicYear) ||
                other.currentAcademicYear == currentAcademicYear) &&
            (identical(other.currentSemester, currentSemester) ||
                other.currentSemester == currentSemester) &&
            (identical(other.activeQrSessionsCount, activeQrSessionsCount) ||
                other.activeQrSessionsCount == activeQrSessionsCount) &&
            (identical(other.databaseConnectivity, databaseConnectivity) ||
                other.databaseConnectivity == databaseConnectivity) &&
            (identical(other.appVersion, appVersion) ||
                other.appVersion == appVersion) &&
            (identical(other.serverTime, serverTime) ||
                other.serverTime == serverTime) &&
            (identical(other.totalExportsCount, totalExportsCount) ||
                other.totalExportsCount == totalExportsCount) &&
            (identical(other.availableReportsCount, availableReportsCount) ||
                other.availableReportsCount == availableReportsCount) &&
            (identical(other.recentExportFormat, recentExportFormat) ||
                other.recentExportFormat == recentExportFormat));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    currentAcademicYear,
    currentSemester,
    activeQrSessionsCount,
    databaseConnectivity,
    appVersion,
    serverTime,
    totalExportsCount,
    availableReportsCount,
    recentExportFormat,
  );

  /// Create a copy of AdminSystemInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminSystemInfoModelImplCopyWith<_$AdminSystemInfoModelImpl>
  get copyWith =>
      __$$AdminSystemInfoModelImplCopyWithImpl<_$AdminSystemInfoModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminSystemInfoModelImplToJson(this);
  }
}

abstract class _AdminSystemInfoModel implements AdminSystemInfoModel {
  const factory _AdminSystemInfoModel({
    required final String currentAcademicYear,
    required final String currentSemester,
    required final int activeQrSessionsCount,
    required final bool databaseConnectivity,
    required final String appVersion,
    required final String serverTime,
    required final int totalExportsCount,
    required final int availableReportsCount,
    final String? recentExportFormat,
  }) = _$AdminSystemInfoModelImpl;

  factory _AdminSystemInfoModel.fromJson(Map<String, dynamic> json) =
      _$AdminSystemInfoModelImpl.fromJson;

  @override
  String get currentAcademicYear;
  @override
  String get currentSemester;
  @override
  int get activeQrSessionsCount;
  @override
  bool get databaseConnectivity;
  @override
  String get appVersion;
  @override
  String get serverTime;
  @override
  int get totalExportsCount;
  @override
  int get availableReportsCount;
  @override
  String? get recentExportFormat;

  /// Create a copy of AdminSystemInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminSystemInfoModelImplCopyWith<_$AdminSystemInfoModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

AdminDashboardModel _$AdminDashboardModelFromJson(Map<String, dynamic> json) {
  return _AdminDashboardModel.fromJson(json);
}

/// @nodoc
mixin _$AdminDashboardModel {
  AdminInfoModel get profile => throw _privateConstructorUsedError;
  List<AdminSummaryCardModel> get summaryCards =>
      throw _privateConstructorUsedError;
  AdminAttendanceSummaryModel get todaySummary =>
      throw _privateConstructorUsedError;
  List<AdminActiveQRSessionModel> get activeSessions =>
      throw _privateConstructorUsedError;
  List<AdminDepartmentStatisticsModel> get departments =>
      throw _privateConstructorUsedError;
  List<AdminFacultyOverviewModel> get facultyOverview =>
      throw _privateConstructorUsedError;
  AdminStudentOverviewModel get studentOverview =>
      throw _privateConstructorUsedError;
  List<AdminRecentActivityModel> get recentActivities =>
      throw _privateConstructorUsedError;
  List<AdminNotificationModel> get notifications =>
      throw _privateConstructorUsedError;
  AdminAnalyticsModel get analytics => throw _privateConstructorUsedError;
  List<AdminQuickActionModel> get quickActions =>
      throw _privateConstructorUsedError;
  AdminSystemInfoModel get systemInfo => throw _privateConstructorUsedError;

  /// Serializes this AdminDashboardModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminDashboardModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminDashboardModelCopyWith<AdminDashboardModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminDashboardModelCopyWith<$Res> {
  factory $AdminDashboardModelCopyWith(
    AdminDashboardModel value,
    $Res Function(AdminDashboardModel) then,
  ) = _$AdminDashboardModelCopyWithImpl<$Res, AdminDashboardModel>;
  @useResult
  $Res call({
    AdminInfoModel profile,
    List<AdminSummaryCardModel> summaryCards,
    AdminAttendanceSummaryModel todaySummary,
    List<AdminActiveQRSessionModel> activeSessions,
    List<AdminDepartmentStatisticsModel> departments,
    List<AdminFacultyOverviewModel> facultyOverview,
    AdminStudentOverviewModel studentOverview,
    List<AdminRecentActivityModel> recentActivities,
    List<AdminNotificationModel> notifications,
    AdminAnalyticsModel analytics,
    List<AdminQuickActionModel> quickActions,
    AdminSystemInfoModel systemInfo,
  });

  $AdminInfoModelCopyWith<$Res> get profile;
  $AdminAttendanceSummaryModelCopyWith<$Res> get todaySummary;
  $AdminStudentOverviewModelCopyWith<$Res> get studentOverview;
  $AdminAnalyticsModelCopyWith<$Res> get analytics;
  $AdminSystemInfoModelCopyWith<$Res> get systemInfo;
}

/// @nodoc
class _$AdminDashboardModelCopyWithImpl<$Res, $Val extends AdminDashboardModel>
    implements $AdminDashboardModelCopyWith<$Res> {
  _$AdminDashboardModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminDashboardModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? profile = null,
    Object? summaryCards = null,
    Object? todaySummary = null,
    Object? activeSessions = null,
    Object? departments = null,
    Object? facultyOverview = null,
    Object? studentOverview = null,
    Object? recentActivities = null,
    Object? notifications = null,
    Object? analytics = null,
    Object? quickActions = null,
    Object? systemInfo = null,
  }) {
    return _then(
      _value.copyWith(
            profile: null == profile
                ? _value.profile
                : profile // ignore: cast_nullable_to_non_nullable
                      as AdminInfoModel,
            summaryCards: null == summaryCards
                ? _value.summaryCards
                : summaryCards // ignore: cast_nullable_to_non_nullable
                      as List<AdminSummaryCardModel>,
            todaySummary: null == todaySummary
                ? _value.todaySummary
                : todaySummary // ignore: cast_nullable_to_non_nullable
                      as AdminAttendanceSummaryModel,
            activeSessions: null == activeSessions
                ? _value.activeSessions
                : activeSessions // ignore: cast_nullable_to_non_nullable
                      as List<AdminActiveQRSessionModel>,
            departments: null == departments
                ? _value.departments
                : departments // ignore: cast_nullable_to_non_nullable
                      as List<AdminDepartmentStatisticsModel>,
            facultyOverview: null == facultyOverview
                ? _value.facultyOverview
                : facultyOverview // ignore: cast_nullable_to_non_nullable
                      as List<AdminFacultyOverviewModel>,
            studentOverview: null == studentOverview
                ? _value.studentOverview
                : studentOverview // ignore: cast_nullable_to_non_nullable
                      as AdminStudentOverviewModel,
            recentActivities: null == recentActivities
                ? _value.recentActivities
                : recentActivities // ignore: cast_nullable_to_non_nullable
                      as List<AdminRecentActivityModel>,
            notifications: null == notifications
                ? _value.notifications
                : notifications // ignore: cast_nullable_to_non_nullable
                      as List<AdminNotificationModel>,
            analytics: null == analytics
                ? _value.analytics
                : analytics // ignore: cast_nullable_to_non_nullable
                      as AdminAnalyticsModel,
            quickActions: null == quickActions
                ? _value.quickActions
                : quickActions // ignore: cast_nullable_to_non_nullable
                      as List<AdminQuickActionModel>,
            systemInfo: null == systemInfo
                ? _value.systemInfo
                : systemInfo // ignore: cast_nullable_to_non_nullable
                      as AdminSystemInfoModel,
          )
          as $Val,
    );
  }

  /// Create a copy of AdminDashboardModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AdminInfoModelCopyWith<$Res> get profile {
    return $AdminInfoModelCopyWith<$Res>(_value.profile, (value) {
      return _then(_value.copyWith(profile: value) as $Val);
    });
  }

  /// Create a copy of AdminDashboardModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AdminAttendanceSummaryModelCopyWith<$Res> get todaySummary {
    return $AdminAttendanceSummaryModelCopyWith<$Res>(_value.todaySummary, (
      value,
    ) {
      return _then(_value.copyWith(todaySummary: value) as $Val);
    });
  }

  /// Create a copy of AdminDashboardModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AdminStudentOverviewModelCopyWith<$Res> get studentOverview {
    return $AdminStudentOverviewModelCopyWith<$Res>(_value.studentOverview, (
      value,
    ) {
      return _then(_value.copyWith(studentOverview: value) as $Val);
    });
  }

  /// Create a copy of AdminDashboardModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AdminAnalyticsModelCopyWith<$Res> get analytics {
    return $AdminAnalyticsModelCopyWith<$Res>(_value.analytics, (value) {
      return _then(_value.copyWith(analytics: value) as $Val);
    });
  }

  /// Create a copy of AdminDashboardModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AdminSystemInfoModelCopyWith<$Res> get systemInfo {
    return $AdminSystemInfoModelCopyWith<$Res>(_value.systemInfo, (value) {
      return _then(_value.copyWith(systemInfo: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AdminDashboardModelImplCopyWith<$Res>
    implements $AdminDashboardModelCopyWith<$Res> {
  factory _$$AdminDashboardModelImplCopyWith(
    _$AdminDashboardModelImpl value,
    $Res Function(_$AdminDashboardModelImpl) then,
  ) = __$$AdminDashboardModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    AdminInfoModel profile,
    List<AdminSummaryCardModel> summaryCards,
    AdminAttendanceSummaryModel todaySummary,
    List<AdminActiveQRSessionModel> activeSessions,
    List<AdminDepartmentStatisticsModel> departments,
    List<AdminFacultyOverviewModel> facultyOverview,
    AdminStudentOverviewModel studentOverview,
    List<AdminRecentActivityModel> recentActivities,
    List<AdminNotificationModel> notifications,
    AdminAnalyticsModel analytics,
    List<AdminQuickActionModel> quickActions,
    AdminSystemInfoModel systemInfo,
  });

  @override
  $AdminInfoModelCopyWith<$Res> get profile;
  @override
  $AdminAttendanceSummaryModelCopyWith<$Res> get todaySummary;
  @override
  $AdminStudentOverviewModelCopyWith<$Res> get studentOverview;
  @override
  $AdminAnalyticsModelCopyWith<$Res> get analytics;
  @override
  $AdminSystemInfoModelCopyWith<$Res> get systemInfo;
}

/// @nodoc
class __$$AdminDashboardModelImplCopyWithImpl<$Res>
    extends _$AdminDashboardModelCopyWithImpl<$Res, _$AdminDashboardModelImpl>
    implements _$$AdminDashboardModelImplCopyWith<$Res> {
  __$$AdminDashboardModelImplCopyWithImpl(
    _$AdminDashboardModelImpl _value,
    $Res Function(_$AdminDashboardModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminDashboardModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? profile = null,
    Object? summaryCards = null,
    Object? todaySummary = null,
    Object? activeSessions = null,
    Object? departments = null,
    Object? facultyOverview = null,
    Object? studentOverview = null,
    Object? recentActivities = null,
    Object? notifications = null,
    Object? analytics = null,
    Object? quickActions = null,
    Object? systemInfo = null,
  }) {
    return _then(
      _$AdminDashboardModelImpl(
        profile: null == profile
            ? _value.profile
            : profile // ignore: cast_nullable_to_non_nullable
                  as AdminInfoModel,
        summaryCards: null == summaryCards
            ? _value._summaryCards
            : summaryCards // ignore: cast_nullable_to_non_nullable
                  as List<AdminSummaryCardModel>,
        todaySummary: null == todaySummary
            ? _value.todaySummary
            : todaySummary // ignore: cast_nullable_to_non_nullable
                  as AdminAttendanceSummaryModel,
        activeSessions: null == activeSessions
            ? _value._activeSessions
            : activeSessions // ignore: cast_nullable_to_non_nullable
                  as List<AdminActiveQRSessionModel>,
        departments: null == departments
            ? _value._departments
            : departments // ignore: cast_nullable_to_non_nullable
                  as List<AdminDepartmentStatisticsModel>,
        facultyOverview: null == facultyOverview
            ? _value._facultyOverview
            : facultyOverview // ignore: cast_nullable_to_non_nullable
                  as List<AdminFacultyOverviewModel>,
        studentOverview: null == studentOverview
            ? _value.studentOverview
            : studentOverview // ignore: cast_nullable_to_non_nullable
                  as AdminStudentOverviewModel,
        recentActivities: null == recentActivities
            ? _value._recentActivities
            : recentActivities // ignore: cast_nullable_to_non_nullable
                  as List<AdminRecentActivityModel>,
        notifications: null == notifications
            ? _value._notifications
            : notifications // ignore: cast_nullable_to_non_nullable
                  as List<AdminNotificationModel>,
        analytics: null == analytics
            ? _value.analytics
            : analytics // ignore: cast_nullable_to_non_nullable
                  as AdminAnalyticsModel,
        quickActions: null == quickActions
            ? _value._quickActions
            : quickActions // ignore: cast_nullable_to_non_nullable
                  as List<AdminQuickActionModel>,
        systemInfo: null == systemInfo
            ? _value.systemInfo
            : systemInfo // ignore: cast_nullable_to_non_nullable
                  as AdminSystemInfoModel,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminDashboardModelImpl implements _AdminDashboardModel {
  const _$AdminDashboardModelImpl({
    required this.profile,
    required final List<AdminSummaryCardModel> summaryCards,
    required this.todaySummary,
    required final List<AdminActiveQRSessionModel> activeSessions,
    required final List<AdminDepartmentStatisticsModel> departments,
    required final List<AdminFacultyOverviewModel> facultyOverview,
    required this.studentOverview,
    required final List<AdminRecentActivityModel> recentActivities,
    required final List<AdminNotificationModel> notifications,
    required this.analytics,
    required final List<AdminQuickActionModel> quickActions,
    required this.systemInfo,
  }) : _summaryCards = summaryCards,
       _activeSessions = activeSessions,
       _departments = departments,
       _facultyOverview = facultyOverview,
       _recentActivities = recentActivities,
       _notifications = notifications,
       _quickActions = quickActions;

  factory _$AdminDashboardModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminDashboardModelImplFromJson(json);

  @override
  final AdminInfoModel profile;
  final List<AdminSummaryCardModel> _summaryCards;
  @override
  List<AdminSummaryCardModel> get summaryCards {
    if (_summaryCards is EqualUnmodifiableListView) return _summaryCards;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_summaryCards);
  }

  @override
  final AdminAttendanceSummaryModel todaySummary;
  final List<AdminActiveQRSessionModel> _activeSessions;
  @override
  List<AdminActiveQRSessionModel> get activeSessions {
    if (_activeSessions is EqualUnmodifiableListView) return _activeSessions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_activeSessions);
  }

  final List<AdminDepartmentStatisticsModel> _departments;
  @override
  List<AdminDepartmentStatisticsModel> get departments {
    if (_departments is EqualUnmodifiableListView) return _departments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_departments);
  }

  final List<AdminFacultyOverviewModel> _facultyOverview;
  @override
  List<AdminFacultyOverviewModel> get facultyOverview {
    if (_facultyOverview is EqualUnmodifiableListView) return _facultyOverview;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_facultyOverview);
  }

  @override
  final AdminStudentOverviewModel studentOverview;
  final List<AdminRecentActivityModel> _recentActivities;
  @override
  List<AdminRecentActivityModel> get recentActivities {
    if (_recentActivities is EqualUnmodifiableListView)
      return _recentActivities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recentActivities);
  }

  final List<AdminNotificationModel> _notifications;
  @override
  List<AdminNotificationModel> get notifications {
    if (_notifications is EqualUnmodifiableListView) return _notifications;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_notifications);
  }

  @override
  final AdminAnalyticsModel analytics;
  final List<AdminQuickActionModel> _quickActions;
  @override
  List<AdminQuickActionModel> get quickActions {
    if (_quickActions is EqualUnmodifiableListView) return _quickActions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_quickActions);
  }

  @override
  final AdminSystemInfoModel systemInfo;

  @override
  String toString() {
    return 'AdminDashboardModel(profile: $profile, summaryCards: $summaryCards, todaySummary: $todaySummary, activeSessions: $activeSessions, departments: $departments, facultyOverview: $facultyOverview, studentOverview: $studentOverview, recentActivities: $recentActivities, notifications: $notifications, analytics: $analytics, quickActions: $quickActions, systemInfo: $systemInfo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminDashboardModelImpl &&
            (identical(other.profile, profile) || other.profile == profile) &&
            const DeepCollectionEquality().equals(
              other._summaryCards,
              _summaryCards,
            ) &&
            (identical(other.todaySummary, todaySummary) ||
                other.todaySummary == todaySummary) &&
            const DeepCollectionEquality().equals(
              other._activeSessions,
              _activeSessions,
            ) &&
            const DeepCollectionEquality().equals(
              other._departments,
              _departments,
            ) &&
            const DeepCollectionEquality().equals(
              other._facultyOverview,
              _facultyOverview,
            ) &&
            (identical(other.studentOverview, studentOverview) ||
                other.studentOverview == studentOverview) &&
            const DeepCollectionEquality().equals(
              other._recentActivities,
              _recentActivities,
            ) &&
            const DeepCollectionEquality().equals(
              other._notifications,
              _notifications,
            ) &&
            (identical(other.analytics, analytics) ||
                other.analytics == analytics) &&
            const DeepCollectionEquality().equals(
              other._quickActions,
              _quickActions,
            ) &&
            (identical(other.systemInfo, systemInfo) ||
                other.systemInfo == systemInfo));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    profile,
    const DeepCollectionEquality().hash(_summaryCards),
    todaySummary,
    const DeepCollectionEquality().hash(_activeSessions),
    const DeepCollectionEquality().hash(_departments),
    const DeepCollectionEquality().hash(_facultyOverview),
    studentOverview,
    const DeepCollectionEquality().hash(_recentActivities),
    const DeepCollectionEquality().hash(_notifications),
    analytics,
    const DeepCollectionEquality().hash(_quickActions),
    systemInfo,
  );

  /// Create a copy of AdminDashboardModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminDashboardModelImplCopyWith<_$AdminDashboardModelImpl> get copyWith =>
      __$$AdminDashboardModelImplCopyWithImpl<_$AdminDashboardModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminDashboardModelImplToJson(this);
  }
}

abstract class _AdminDashboardModel implements AdminDashboardModel {
  const factory _AdminDashboardModel({
    required final AdminInfoModel profile,
    required final List<AdminSummaryCardModel> summaryCards,
    required final AdminAttendanceSummaryModel todaySummary,
    required final List<AdminActiveQRSessionModel> activeSessions,
    required final List<AdminDepartmentStatisticsModel> departments,
    required final List<AdminFacultyOverviewModel> facultyOverview,
    required final AdminStudentOverviewModel studentOverview,
    required final List<AdminRecentActivityModel> recentActivities,
    required final List<AdminNotificationModel> notifications,
    required final AdminAnalyticsModel analytics,
    required final List<AdminQuickActionModel> quickActions,
    required final AdminSystemInfoModel systemInfo,
  }) = _$AdminDashboardModelImpl;

  factory _AdminDashboardModel.fromJson(Map<String, dynamic> json) =
      _$AdminDashboardModelImpl.fromJson;

  @override
  AdminInfoModel get profile;
  @override
  List<AdminSummaryCardModel> get summaryCards;
  @override
  AdminAttendanceSummaryModel get todaySummary;
  @override
  List<AdminActiveQRSessionModel> get activeSessions;
  @override
  List<AdminDepartmentStatisticsModel> get departments;
  @override
  List<AdminFacultyOverviewModel> get facultyOverview;
  @override
  AdminStudentOverviewModel get studentOverview;
  @override
  List<AdminRecentActivityModel> get recentActivities;
  @override
  List<AdminNotificationModel> get notifications;
  @override
  AdminAnalyticsModel get analytics;
  @override
  List<AdminQuickActionModel> get quickActions;
  @override
  AdminSystemInfoModel get systemInfo;

  /// Create a copy of AdminDashboardModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminDashboardModelImplCopyWith<_$AdminDashboardModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
