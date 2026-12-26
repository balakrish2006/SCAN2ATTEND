// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_history_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$AttendanceHistoryState {
  List<AttendanceResponseModel> get allRecords =>
      throw _privateConstructorUsedError;
  List<AttendanceResponseModel> get filteredRecords =>
      throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get size => throw _privateConstructorUsedError;
  bool get hasReachedMax => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isLoadingMore => throw _privateConstructorUsedError;
  String? get statusFilter =>
      throw _privateConstructorUsedError; // PRESENT, ABSENT, EXCUSED
  String? get errorMessage => throw _privateConstructorUsedError;

  /// Create a copy of AttendanceHistoryState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AttendanceHistoryStateCopyWith<AttendanceHistoryState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AttendanceHistoryStateCopyWith<$Res> {
  factory $AttendanceHistoryStateCopyWith(
    AttendanceHistoryState value,
    $Res Function(AttendanceHistoryState) then,
  ) = _$AttendanceHistoryStateCopyWithImpl<$Res, AttendanceHistoryState>;
  @useResult
  $Res call({
    List<AttendanceResponseModel> allRecords,
    List<AttendanceResponseModel> filteredRecords,
    int page,
    int size,
    bool hasReachedMax,
    bool isLoading,
    bool isLoadingMore,
    String? statusFilter,
    String? errorMessage,
  });
}

/// @nodoc
class _$AttendanceHistoryStateCopyWithImpl<
  $Res,
  $Val extends AttendanceHistoryState
>
    implements $AttendanceHistoryStateCopyWith<$Res> {
  _$AttendanceHistoryStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AttendanceHistoryState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? allRecords = null,
    Object? filteredRecords = null,
    Object? page = null,
    Object? size = null,
    Object? hasReachedMax = null,
    Object? isLoading = null,
    Object? isLoadingMore = null,
    Object? statusFilter = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _value.copyWith(
            allRecords: null == allRecords
                ? _value.allRecords
                : allRecords // ignore: cast_nullable_to_non_nullable
                      as List<AttendanceResponseModel>,
            filteredRecords: null == filteredRecords
                ? _value.filteredRecords
                : filteredRecords // ignore: cast_nullable_to_non_nullable
                      as List<AttendanceResponseModel>,
            page: null == page
                ? _value.page
                : page // ignore: cast_nullable_to_non_nullable
                      as int,
            size: null == size
                ? _value.size
                : size // ignore: cast_nullable_to_non_nullable
                      as int,
            hasReachedMax: null == hasReachedMax
                ? _value.hasReachedMax
                : hasReachedMax // ignore: cast_nullable_to_non_nullable
                      as bool,
            isLoading: null == isLoading
                ? _value.isLoading
                : isLoading // ignore: cast_nullable_to_non_nullable
                      as bool,
            isLoadingMore: null == isLoadingMore
                ? _value.isLoadingMore
                : isLoadingMore // ignore: cast_nullable_to_non_nullable
                      as bool,
            statusFilter: freezed == statusFilter
                ? _value.statusFilter
                : statusFilter // ignore: cast_nullable_to_non_nullable
                      as String?,
            errorMessage: freezed == errorMessage
                ? _value.errorMessage
                : errorMessage // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AttendanceHistoryStateImplCopyWith<$Res>
    implements $AttendanceHistoryStateCopyWith<$Res> {
  factory _$$AttendanceHistoryStateImplCopyWith(
    _$AttendanceHistoryStateImpl value,
    $Res Function(_$AttendanceHistoryStateImpl) then,
  ) = __$$AttendanceHistoryStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<AttendanceResponseModel> allRecords,
    List<AttendanceResponseModel> filteredRecords,
    int page,
    int size,
    bool hasReachedMax,
    bool isLoading,
    bool isLoadingMore,
    String? statusFilter,
    String? errorMessage,
  });
}

/// @nodoc
class __$$AttendanceHistoryStateImplCopyWithImpl<$Res>
    extends
        _$AttendanceHistoryStateCopyWithImpl<$Res, _$AttendanceHistoryStateImpl>
    implements _$$AttendanceHistoryStateImplCopyWith<$Res> {
  __$$AttendanceHistoryStateImplCopyWithImpl(
    _$AttendanceHistoryStateImpl _value,
    $Res Function(_$AttendanceHistoryStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AttendanceHistoryState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? allRecords = null,
    Object? filteredRecords = null,
    Object? page = null,
    Object? size = null,
    Object? hasReachedMax = null,
    Object? isLoading = null,
    Object? isLoadingMore = null,
    Object? statusFilter = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _$AttendanceHistoryStateImpl(
        allRecords: null == allRecords
            ? _value._allRecords
            : allRecords // ignore: cast_nullable_to_non_nullable
                  as List<AttendanceResponseModel>,
        filteredRecords: null == filteredRecords
            ? _value._filteredRecords
            : filteredRecords // ignore: cast_nullable_to_non_nullable
                  as List<AttendanceResponseModel>,
        page: null == page
            ? _value.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        size: null == size
            ? _value.size
            : size // ignore: cast_nullable_to_non_nullable
                  as int,
        hasReachedMax: null == hasReachedMax
            ? _value.hasReachedMax
            : hasReachedMax // ignore: cast_nullable_to_non_nullable
                  as bool,
        isLoading: null == isLoading
            ? _value.isLoading
            : isLoading // ignore: cast_nullable_to_non_nullable
                  as bool,
        isLoadingMore: null == isLoadingMore
            ? _value.isLoadingMore
            : isLoadingMore // ignore: cast_nullable_to_non_nullable
                  as bool,
        statusFilter: freezed == statusFilter
            ? _value.statusFilter
            : statusFilter // ignore: cast_nullable_to_non_nullable
                  as String?,
        errorMessage: freezed == errorMessage
            ? _value.errorMessage
            : errorMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$AttendanceHistoryStateImpl implements _AttendanceHistoryState {
  const _$AttendanceHistoryStateImpl({
    final List<AttendanceResponseModel> allRecords = const [],
    final List<AttendanceResponseModel> filteredRecords = const [],
    this.page = 0,
    this.size = 10,
    this.hasReachedMax = false,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.statusFilter,
    this.errorMessage,
  }) : _allRecords = allRecords,
       _filteredRecords = filteredRecords;

  final List<AttendanceResponseModel> _allRecords;
  @override
  @JsonKey()
  List<AttendanceResponseModel> get allRecords {
    if (_allRecords is EqualUnmodifiableListView) return _allRecords;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_allRecords);
  }

  final List<AttendanceResponseModel> _filteredRecords;
  @override
  @JsonKey()
  List<AttendanceResponseModel> get filteredRecords {
    if (_filteredRecords is EqualUnmodifiableListView) return _filteredRecords;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_filteredRecords);
  }

  @override
  @JsonKey()
  final int page;
  @override
  @JsonKey()
  final int size;
  @override
  @JsonKey()
  final bool hasReachedMax;
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isLoadingMore;
  @override
  final String? statusFilter;
  // PRESENT, ABSENT, EXCUSED
  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'AttendanceHistoryState(allRecords: $allRecords, filteredRecords: $filteredRecords, page: $page, size: $size, hasReachedMax: $hasReachedMax, isLoading: $isLoading, isLoadingMore: $isLoadingMore, statusFilter: $statusFilter, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AttendanceHistoryStateImpl &&
            const DeepCollectionEquality().equals(
              other._allRecords,
              _allRecords,
            ) &&
            const DeepCollectionEquality().equals(
              other._filteredRecords,
              _filteredRecords,
            ) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.hasReachedMax, hasReachedMax) ||
                other.hasReachedMax == hasReachedMax) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isLoadingMore, isLoadingMore) ||
                other.isLoadingMore == isLoadingMore) &&
            (identical(other.statusFilter, statusFilter) ||
                other.statusFilter == statusFilter) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_allRecords),
    const DeepCollectionEquality().hash(_filteredRecords),
    page,
    size,
    hasReachedMax,
    isLoading,
    isLoadingMore,
    statusFilter,
    errorMessage,
  );

  /// Create a copy of AttendanceHistoryState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AttendanceHistoryStateImplCopyWith<_$AttendanceHistoryStateImpl>
  get copyWith =>
      __$$AttendanceHistoryStateImplCopyWithImpl<_$AttendanceHistoryStateImpl>(
        this,
        _$identity,
      );
}

abstract class _AttendanceHistoryState implements AttendanceHistoryState {
  const factory _AttendanceHistoryState({
    final List<AttendanceResponseModel> allRecords,
    final List<AttendanceResponseModel> filteredRecords,
    final int page,
    final int size,
    final bool hasReachedMax,
    final bool isLoading,
    final bool isLoadingMore,
    final String? statusFilter,
    final String? errorMessage,
  }) = _$AttendanceHistoryStateImpl;

  @override
  List<AttendanceResponseModel> get allRecords;
  @override
  List<AttendanceResponseModel> get filteredRecords;
  @override
  int get page;
  @override
  int get size;
  @override
  bool get hasReachedMax;
  @override
  bool get isLoading;
  @override
  bool get isLoadingMore;
  @override
  String? get statusFilter; // PRESENT, ABSENT, EXCUSED
  @override
  String? get errorMessage;

  /// Create a copy of AttendanceHistoryState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AttendanceHistoryStateImplCopyWith<_$AttendanceHistoryStateImpl>
  get copyWith => throw _privateConstructorUsedError;
}
