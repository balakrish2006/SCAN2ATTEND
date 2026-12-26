// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_reports_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$AdminReportsState {
  AdminReportType get selectedType => throw _privateConstructorUsedError;
  int? get selectedId => throw _privateConstructorUsedError;
  DateTime? get startDate => throw _privateConstructorUsedError;
  DateTime? get endDate => throw _privateConstructorUsedError;
  AsyncValue<dynamic> get reportResult => throw _privateConstructorUsedError;
  AsyncValue<List<AttendanceSessionResponseModel>> get sessions =>
      throw _privateConstructorUsedError;

  /// Create a copy of AdminReportsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminReportsStateCopyWith<AdminReportsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminReportsStateCopyWith<$Res> {
  factory $AdminReportsStateCopyWith(
    AdminReportsState value,
    $Res Function(AdminReportsState) then,
  ) = _$AdminReportsStateCopyWithImpl<$Res, AdminReportsState>;
  @useResult
  $Res call({
    AdminReportType selectedType,
    int? selectedId,
    DateTime? startDate,
    DateTime? endDate,
    AsyncValue<dynamic> reportResult,
    AsyncValue<List<AttendanceSessionResponseModel>> sessions,
  });
}

/// @nodoc
class _$AdminReportsStateCopyWithImpl<$Res, $Val extends AdminReportsState>
    implements $AdminReportsStateCopyWith<$Res> {
  _$AdminReportsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminReportsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? selectedType = null,
    Object? selectedId = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? reportResult = null,
    Object? sessions = null,
  }) {
    return _then(
      _value.copyWith(
            selectedType: null == selectedType
                ? _value.selectedType
                : selectedType // ignore: cast_nullable_to_non_nullable
                      as AdminReportType,
            selectedId: freezed == selectedId
                ? _value.selectedId
                : selectedId // ignore: cast_nullable_to_non_nullable
                      as int?,
            startDate: freezed == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            endDate: freezed == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            reportResult: null == reportResult
                ? _value.reportResult
                : reportResult // ignore: cast_nullable_to_non_nullable
                      as AsyncValue<dynamic>,
            sessions: null == sessions
                ? _value.sessions
                : sessions // ignore: cast_nullable_to_non_nullable
                      as AsyncValue<List<AttendanceSessionResponseModel>>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AdminReportsStateImplCopyWith<$Res>
    implements $AdminReportsStateCopyWith<$Res> {
  factory _$$AdminReportsStateImplCopyWith(
    _$AdminReportsStateImpl value,
    $Res Function(_$AdminReportsStateImpl) then,
  ) = __$$AdminReportsStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    AdminReportType selectedType,
    int? selectedId,
    DateTime? startDate,
    DateTime? endDate,
    AsyncValue<dynamic> reportResult,
    AsyncValue<List<AttendanceSessionResponseModel>> sessions,
  });
}

/// @nodoc
class __$$AdminReportsStateImplCopyWithImpl<$Res>
    extends _$AdminReportsStateCopyWithImpl<$Res, _$AdminReportsStateImpl>
    implements _$$AdminReportsStateImplCopyWith<$Res> {
  __$$AdminReportsStateImplCopyWithImpl(
    _$AdminReportsStateImpl _value,
    $Res Function(_$AdminReportsStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdminReportsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? selectedType = null,
    Object? selectedId = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? reportResult = null,
    Object? sessions = null,
  }) {
    return _then(
      _$AdminReportsStateImpl(
        selectedType: null == selectedType
            ? _value.selectedType
            : selectedType // ignore: cast_nullable_to_non_nullable
                  as AdminReportType,
        selectedId: freezed == selectedId
            ? _value.selectedId
            : selectedId // ignore: cast_nullable_to_non_nullable
                  as int?,
        startDate: freezed == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        endDate: freezed == endDate
            ? _value.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        reportResult: null == reportResult
            ? _value.reportResult
            : reportResult // ignore: cast_nullable_to_non_nullable
                  as AsyncValue<dynamic>,
        sessions: null == sessions
            ? _value.sessions
            : sessions // ignore: cast_nullable_to_non_nullable
                  as AsyncValue<List<AttendanceSessionResponseModel>>,
      ),
    );
  }
}

/// @nodoc

class _$AdminReportsStateImpl implements _AdminReportsState {
  const _$AdminReportsStateImpl({
    this.selectedType = AdminReportType.department,
    this.selectedId,
    this.startDate,
    this.endDate,
    this.reportResult = const AsyncValue.data(null),
    this.sessions = const AsyncValue.data([]),
  });

  @override
  @JsonKey()
  final AdminReportType selectedType;
  @override
  final int? selectedId;
  @override
  final DateTime? startDate;
  @override
  final DateTime? endDate;
  @override
  @JsonKey()
  final AsyncValue<dynamic> reportResult;
  @override
  @JsonKey()
  final AsyncValue<List<AttendanceSessionResponseModel>> sessions;

  @override
  String toString() {
    return 'AdminReportsState(selectedType: $selectedType, selectedId: $selectedId, startDate: $startDate, endDate: $endDate, reportResult: $reportResult, sessions: $sessions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminReportsStateImpl &&
            (identical(other.selectedType, selectedType) ||
                other.selectedType == selectedType) &&
            (identical(other.selectedId, selectedId) ||
                other.selectedId == selectedId) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.reportResult, reportResult) ||
                other.reportResult == reportResult) &&
            (identical(other.sessions, sessions) ||
                other.sessions == sessions));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    selectedType,
    selectedId,
    startDate,
    endDate,
    reportResult,
    sessions,
  );

  /// Create a copy of AdminReportsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminReportsStateImplCopyWith<_$AdminReportsStateImpl> get copyWith =>
      __$$AdminReportsStateImplCopyWithImpl<_$AdminReportsStateImpl>(
        this,
        _$identity,
      );
}

abstract class _AdminReportsState implements AdminReportsState {
  const factory _AdminReportsState({
    final AdminReportType selectedType,
    final int? selectedId,
    final DateTime? startDate,
    final DateTime? endDate,
    final AsyncValue<dynamic> reportResult,
    final AsyncValue<List<AttendanceSessionResponseModel>> sessions,
  }) = _$AdminReportsStateImpl;

  @override
  AdminReportType get selectedType;
  @override
  int? get selectedId;
  @override
  DateTime? get startDate;
  @override
  DateTime? get endDate;
  @override
  AsyncValue<dynamic> get reportResult;
  @override
  AsyncValue<List<AttendanceSessionResponseModel>> get sessions;

  /// Create a copy of AdminReportsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminReportsStateImplCopyWith<_$AdminReportsStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
