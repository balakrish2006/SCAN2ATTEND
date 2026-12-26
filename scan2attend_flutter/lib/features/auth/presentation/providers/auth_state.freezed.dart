// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$AuthState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingSession,
    required TResult Function() authenticating,
    required TResult Function(String token, String role, UserMetadata user)
    authenticated,
    required TResult Function(String? errorMessage) unauthenticated,
    required TResult Function(String errorMessage) sessionRestoreFailed,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingSession,
    TResult? Function()? authenticating,
    TResult? Function(String token, String role, UserMetadata user)?
    authenticated,
    TResult? Function(String? errorMessage)? unauthenticated,
    TResult? Function(String errorMessage)? sessionRestoreFailed,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingSession,
    TResult Function()? authenticating,
    TResult Function(String token, String role, UserMetadata user)?
    authenticated,
    TResult Function(String? errorMessage)? unauthenticated,
    TResult Function(String errorMessage)? sessionRestoreFailed,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthInitial value) initial,
    required TResult Function(CheckingSession value) checkingSession,
    required TResult Function(Authenticating value) authenticating,
    required TResult Function(Authenticated value) authenticated,
    required TResult Function(Unauthenticated value) unauthenticated,
    required TResult Function(SessionRestoreFailed value) sessionRestoreFailed,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthInitial value)? initial,
    TResult? Function(CheckingSession value)? checkingSession,
    TResult? Function(Authenticating value)? authenticating,
    TResult? Function(Authenticated value)? authenticated,
    TResult? Function(Unauthenticated value)? unauthenticated,
    TResult? Function(SessionRestoreFailed value)? sessionRestoreFailed,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthInitial value)? initial,
    TResult Function(CheckingSession value)? checkingSession,
    TResult Function(Authenticating value)? authenticating,
    TResult Function(Authenticated value)? authenticated,
    TResult Function(Unauthenticated value)? unauthenticated,
    TResult Function(SessionRestoreFailed value)? sessionRestoreFailed,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthStateCopyWith<$Res> {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) then) =
      _$AuthStateCopyWithImpl<$Res, AuthState>;
}

/// @nodoc
class _$AuthStateCopyWithImpl<$Res, $Val extends AuthState>
    implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$AuthInitialImplCopyWith<$Res> {
  factory _$$AuthInitialImplCopyWith(
    _$AuthInitialImpl value,
    $Res Function(_$AuthInitialImpl) then,
  ) = __$$AuthInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AuthInitialImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$AuthInitialImpl>
    implements _$$AuthInitialImplCopyWith<$Res> {
  __$$AuthInitialImplCopyWithImpl(
    _$AuthInitialImpl _value,
    $Res Function(_$AuthInitialImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AuthInitialImpl implements AuthInitial {
  const _$AuthInitialImpl();

  @override
  String toString() {
    return 'AuthState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$AuthInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingSession,
    required TResult Function() authenticating,
    required TResult Function(String token, String role, UserMetadata user)
    authenticated,
    required TResult Function(String? errorMessage) unauthenticated,
    required TResult Function(String errorMessage) sessionRestoreFailed,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingSession,
    TResult? Function()? authenticating,
    TResult? Function(String token, String role, UserMetadata user)?
    authenticated,
    TResult? Function(String? errorMessage)? unauthenticated,
    TResult? Function(String errorMessage)? sessionRestoreFailed,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingSession,
    TResult Function()? authenticating,
    TResult Function(String token, String role, UserMetadata user)?
    authenticated,
    TResult Function(String? errorMessage)? unauthenticated,
    TResult Function(String errorMessage)? sessionRestoreFailed,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthInitial value) initial,
    required TResult Function(CheckingSession value) checkingSession,
    required TResult Function(Authenticating value) authenticating,
    required TResult Function(Authenticated value) authenticated,
    required TResult Function(Unauthenticated value) unauthenticated,
    required TResult Function(SessionRestoreFailed value) sessionRestoreFailed,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthInitial value)? initial,
    TResult? Function(CheckingSession value)? checkingSession,
    TResult? Function(Authenticating value)? authenticating,
    TResult? Function(Authenticated value)? authenticated,
    TResult? Function(Unauthenticated value)? unauthenticated,
    TResult? Function(SessionRestoreFailed value)? sessionRestoreFailed,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthInitial value)? initial,
    TResult Function(CheckingSession value)? checkingSession,
    TResult Function(Authenticating value)? authenticating,
    TResult Function(Authenticated value)? authenticated,
    TResult Function(Unauthenticated value)? unauthenticated,
    TResult Function(SessionRestoreFailed value)? sessionRestoreFailed,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class AuthInitial implements AuthState {
  const factory AuthInitial() = _$AuthInitialImpl;
}

/// @nodoc
abstract class _$$CheckingSessionImplCopyWith<$Res> {
  factory _$$CheckingSessionImplCopyWith(
    _$CheckingSessionImpl value,
    $Res Function(_$CheckingSessionImpl) then,
  ) = __$$CheckingSessionImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$CheckingSessionImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$CheckingSessionImpl>
    implements _$$CheckingSessionImplCopyWith<$Res> {
  __$$CheckingSessionImplCopyWithImpl(
    _$CheckingSessionImpl _value,
    $Res Function(_$CheckingSessionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$CheckingSessionImpl implements CheckingSession {
  const _$CheckingSessionImpl();

  @override
  String toString() {
    return 'AuthState.checkingSession()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$CheckingSessionImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingSession,
    required TResult Function() authenticating,
    required TResult Function(String token, String role, UserMetadata user)
    authenticated,
    required TResult Function(String? errorMessage) unauthenticated,
    required TResult Function(String errorMessage) sessionRestoreFailed,
  }) {
    return checkingSession();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingSession,
    TResult? Function()? authenticating,
    TResult? Function(String token, String role, UserMetadata user)?
    authenticated,
    TResult? Function(String? errorMessage)? unauthenticated,
    TResult? Function(String errorMessage)? sessionRestoreFailed,
  }) {
    return checkingSession?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingSession,
    TResult Function()? authenticating,
    TResult Function(String token, String role, UserMetadata user)?
    authenticated,
    TResult Function(String? errorMessage)? unauthenticated,
    TResult Function(String errorMessage)? sessionRestoreFailed,
    required TResult orElse(),
  }) {
    if (checkingSession != null) {
      return checkingSession();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthInitial value) initial,
    required TResult Function(CheckingSession value) checkingSession,
    required TResult Function(Authenticating value) authenticating,
    required TResult Function(Authenticated value) authenticated,
    required TResult Function(Unauthenticated value) unauthenticated,
    required TResult Function(SessionRestoreFailed value) sessionRestoreFailed,
  }) {
    return checkingSession(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthInitial value)? initial,
    TResult? Function(CheckingSession value)? checkingSession,
    TResult? Function(Authenticating value)? authenticating,
    TResult? Function(Authenticated value)? authenticated,
    TResult? Function(Unauthenticated value)? unauthenticated,
    TResult? Function(SessionRestoreFailed value)? sessionRestoreFailed,
  }) {
    return checkingSession?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthInitial value)? initial,
    TResult Function(CheckingSession value)? checkingSession,
    TResult Function(Authenticating value)? authenticating,
    TResult Function(Authenticated value)? authenticated,
    TResult Function(Unauthenticated value)? unauthenticated,
    TResult Function(SessionRestoreFailed value)? sessionRestoreFailed,
    required TResult orElse(),
  }) {
    if (checkingSession != null) {
      return checkingSession(this);
    }
    return orElse();
  }
}

abstract class CheckingSession implements AuthState {
  const factory CheckingSession() = _$CheckingSessionImpl;
}

/// @nodoc
abstract class _$$AuthenticatingImplCopyWith<$Res> {
  factory _$$AuthenticatingImplCopyWith(
    _$AuthenticatingImpl value,
    $Res Function(_$AuthenticatingImpl) then,
  ) = __$$AuthenticatingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AuthenticatingImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$AuthenticatingImpl>
    implements _$$AuthenticatingImplCopyWith<$Res> {
  __$$AuthenticatingImplCopyWithImpl(
    _$AuthenticatingImpl _value,
    $Res Function(_$AuthenticatingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AuthenticatingImpl implements Authenticating {
  const _$AuthenticatingImpl();

  @override
  String toString() {
    return 'AuthState.authenticating()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$AuthenticatingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingSession,
    required TResult Function() authenticating,
    required TResult Function(String token, String role, UserMetadata user)
    authenticated,
    required TResult Function(String? errorMessage) unauthenticated,
    required TResult Function(String errorMessage) sessionRestoreFailed,
  }) {
    return authenticating();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingSession,
    TResult? Function()? authenticating,
    TResult? Function(String token, String role, UserMetadata user)?
    authenticated,
    TResult? Function(String? errorMessage)? unauthenticated,
    TResult? Function(String errorMessage)? sessionRestoreFailed,
  }) {
    return authenticating?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingSession,
    TResult Function()? authenticating,
    TResult Function(String token, String role, UserMetadata user)?
    authenticated,
    TResult Function(String? errorMessage)? unauthenticated,
    TResult Function(String errorMessage)? sessionRestoreFailed,
    required TResult orElse(),
  }) {
    if (authenticating != null) {
      return authenticating();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthInitial value) initial,
    required TResult Function(CheckingSession value) checkingSession,
    required TResult Function(Authenticating value) authenticating,
    required TResult Function(Authenticated value) authenticated,
    required TResult Function(Unauthenticated value) unauthenticated,
    required TResult Function(SessionRestoreFailed value) sessionRestoreFailed,
  }) {
    return authenticating(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthInitial value)? initial,
    TResult? Function(CheckingSession value)? checkingSession,
    TResult? Function(Authenticating value)? authenticating,
    TResult? Function(Authenticated value)? authenticated,
    TResult? Function(Unauthenticated value)? unauthenticated,
    TResult? Function(SessionRestoreFailed value)? sessionRestoreFailed,
  }) {
    return authenticating?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthInitial value)? initial,
    TResult Function(CheckingSession value)? checkingSession,
    TResult Function(Authenticating value)? authenticating,
    TResult Function(Authenticated value)? authenticated,
    TResult Function(Unauthenticated value)? unauthenticated,
    TResult Function(SessionRestoreFailed value)? sessionRestoreFailed,
    required TResult orElse(),
  }) {
    if (authenticating != null) {
      return authenticating(this);
    }
    return orElse();
  }
}

abstract class Authenticating implements AuthState {
  const factory Authenticating() = _$AuthenticatingImpl;
}

/// @nodoc
abstract class _$$AuthenticatedImplCopyWith<$Res> {
  factory _$$AuthenticatedImplCopyWith(
    _$AuthenticatedImpl value,
    $Res Function(_$AuthenticatedImpl) then,
  ) = __$$AuthenticatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String token, String role, UserMetadata user});

  $UserMetadataCopyWith<$Res> get user;
}

/// @nodoc
class __$$AuthenticatedImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$AuthenticatedImpl>
    implements _$$AuthenticatedImplCopyWith<$Res> {
  __$$AuthenticatedImplCopyWithImpl(
    _$AuthenticatedImpl _value,
    $Res Function(_$AuthenticatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? token = null, Object? role = null, Object? user = null}) {
    return _then(
      _$AuthenticatedImpl(
        token: null == token
            ? _value.token
            : token // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String,
        user: null == user
            ? _value.user
            : user // ignore: cast_nullable_to_non_nullable
                  as UserMetadata,
      ),
    );
  }

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserMetadataCopyWith<$Res> get user {
    return $UserMetadataCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value));
    });
  }
}

/// @nodoc

class _$AuthenticatedImpl implements Authenticated {
  const _$AuthenticatedImpl({
    required this.token,
    required this.role,
    required this.user,
  });

  @override
  final String token;
  @override
  final String role;
  @override
  final UserMetadata user;

  @override
  String toString() {
    return 'AuthState.authenticated(token: $token, role: $role, user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthenticatedImpl &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(runtimeType, token, role, user);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthenticatedImplCopyWith<_$AuthenticatedImpl> get copyWith =>
      __$$AuthenticatedImplCopyWithImpl<_$AuthenticatedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingSession,
    required TResult Function() authenticating,
    required TResult Function(String token, String role, UserMetadata user)
    authenticated,
    required TResult Function(String? errorMessage) unauthenticated,
    required TResult Function(String errorMessage) sessionRestoreFailed,
  }) {
    return authenticated(token, role, user);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingSession,
    TResult? Function()? authenticating,
    TResult? Function(String token, String role, UserMetadata user)?
    authenticated,
    TResult? Function(String? errorMessage)? unauthenticated,
    TResult? Function(String errorMessage)? sessionRestoreFailed,
  }) {
    return authenticated?.call(token, role, user);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingSession,
    TResult Function()? authenticating,
    TResult Function(String token, String role, UserMetadata user)?
    authenticated,
    TResult Function(String? errorMessage)? unauthenticated,
    TResult Function(String errorMessage)? sessionRestoreFailed,
    required TResult orElse(),
  }) {
    if (authenticated != null) {
      return authenticated(token, role, user);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthInitial value) initial,
    required TResult Function(CheckingSession value) checkingSession,
    required TResult Function(Authenticating value) authenticating,
    required TResult Function(Authenticated value) authenticated,
    required TResult Function(Unauthenticated value) unauthenticated,
    required TResult Function(SessionRestoreFailed value) sessionRestoreFailed,
  }) {
    return authenticated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthInitial value)? initial,
    TResult? Function(CheckingSession value)? checkingSession,
    TResult? Function(Authenticating value)? authenticating,
    TResult? Function(Authenticated value)? authenticated,
    TResult? Function(Unauthenticated value)? unauthenticated,
    TResult? Function(SessionRestoreFailed value)? sessionRestoreFailed,
  }) {
    return authenticated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthInitial value)? initial,
    TResult Function(CheckingSession value)? checkingSession,
    TResult Function(Authenticating value)? authenticating,
    TResult Function(Authenticated value)? authenticated,
    TResult Function(Unauthenticated value)? unauthenticated,
    TResult Function(SessionRestoreFailed value)? sessionRestoreFailed,
    required TResult orElse(),
  }) {
    if (authenticated != null) {
      return authenticated(this);
    }
    return orElse();
  }
}

abstract class Authenticated implements AuthState {
  const factory Authenticated({
    required final String token,
    required final String role,
    required final UserMetadata user,
  }) = _$AuthenticatedImpl;

  String get token;
  String get role;
  UserMetadata get user;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthenticatedImplCopyWith<_$AuthenticatedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UnauthenticatedImplCopyWith<$Res> {
  factory _$$UnauthenticatedImplCopyWith(
    _$UnauthenticatedImpl value,
    $Res Function(_$UnauthenticatedImpl) then,
  ) = __$$UnauthenticatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? errorMessage});
}

/// @nodoc
class __$$UnauthenticatedImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$UnauthenticatedImpl>
    implements _$$UnauthenticatedImplCopyWith<$Res> {
  __$$UnauthenticatedImplCopyWithImpl(
    _$UnauthenticatedImpl _value,
    $Res Function(_$UnauthenticatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? errorMessage = freezed}) {
    return _then(
      _$UnauthenticatedImpl(
        errorMessage: freezed == errorMessage
            ? _value.errorMessage
            : errorMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$UnauthenticatedImpl implements Unauthenticated {
  const _$UnauthenticatedImpl({this.errorMessage});

  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'AuthState.unauthenticated(errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnauthenticatedImpl &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, errorMessage);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UnauthenticatedImplCopyWith<_$UnauthenticatedImpl> get copyWith =>
      __$$UnauthenticatedImplCopyWithImpl<_$UnauthenticatedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingSession,
    required TResult Function() authenticating,
    required TResult Function(String token, String role, UserMetadata user)
    authenticated,
    required TResult Function(String? errorMessage) unauthenticated,
    required TResult Function(String errorMessage) sessionRestoreFailed,
  }) {
    return unauthenticated(errorMessage);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingSession,
    TResult? Function()? authenticating,
    TResult? Function(String token, String role, UserMetadata user)?
    authenticated,
    TResult? Function(String? errorMessage)? unauthenticated,
    TResult? Function(String errorMessage)? sessionRestoreFailed,
  }) {
    return unauthenticated?.call(errorMessage);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingSession,
    TResult Function()? authenticating,
    TResult Function(String token, String role, UserMetadata user)?
    authenticated,
    TResult Function(String? errorMessage)? unauthenticated,
    TResult Function(String errorMessage)? sessionRestoreFailed,
    required TResult orElse(),
  }) {
    if (unauthenticated != null) {
      return unauthenticated(errorMessage);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthInitial value) initial,
    required TResult Function(CheckingSession value) checkingSession,
    required TResult Function(Authenticating value) authenticating,
    required TResult Function(Authenticated value) authenticated,
    required TResult Function(Unauthenticated value) unauthenticated,
    required TResult Function(SessionRestoreFailed value) sessionRestoreFailed,
  }) {
    return unauthenticated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthInitial value)? initial,
    TResult? Function(CheckingSession value)? checkingSession,
    TResult? Function(Authenticating value)? authenticating,
    TResult? Function(Authenticated value)? authenticated,
    TResult? Function(Unauthenticated value)? unauthenticated,
    TResult? Function(SessionRestoreFailed value)? sessionRestoreFailed,
  }) {
    return unauthenticated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthInitial value)? initial,
    TResult Function(CheckingSession value)? checkingSession,
    TResult Function(Authenticating value)? authenticating,
    TResult Function(Authenticated value)? authenticated,
    TResult Function(Unauthenticated value)? unauthenticated,
    TResult Function(SessionRestoreFailed value)? sessionRestoreFailed,
    required TResult orElse(),
  }) {
    if (unauthenticated != null) {
      return unauthenticated(this);
    }
    return orElse();
  }
}

abstract class Unauthenticated implements AuthState {
  const factory Unauthenticated({final String? errorMessage}) =
      _$UnauthenticatedImpl;

  String? get errorMessage;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UnauthenticatedImplCopyWith<_$UnauthenticatedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SessionRestoreFailedImplCopyWith<$Res> {
  factory _$$SessionRestoreFailedImplCopyWith(
    _$SessionRestoreFailedImpl value,
    $Res Function(_$SessionRestoreFailedImpl) then,
  ) = __$$SessionRestoreFailedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String errorMessage});
}

/// @nodoc
class __$$SessionRestoreFailedImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$SessionRestoreFailedImpl>
    implements _$$SessionRestoreFailedImplCopyWith<$Res> {
  __$$SessionRestoreFailedImplCopyWithImpl(
    _$SessionRestoreFailedImpl _value,
    $Res Function(_$SessionRestoreFailedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? errorMessage = null}) {
    return _then(
      _$SessionRestoreFailedImpl(
        errorMessage: null == errorMessage
            ? _value.errorMessage
            : errorMessage // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$SessionRestoreFailedImpl implements SessionRestoreFailed {
  const _$SessionRestoreFailedImpl({required this.errorMessage});

  @override
  final String errorMessage;

  @override
  String toString() {
    return 'AuthState.sessionRestoreFailed(errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SessionRestoreFailedImpl &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, errorMessage);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SessionRestoreFailedImplCopyWith<_$SessionRestoreFailedImpl>
  get copyWith =>
      __$$SessionRestoreFailedImplCopyWithImpl<_$SessionRestoreFailedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checkingSession,
    required TResult Function() authenticating,
    required TResult Function(String token, String role, UserMetadata user)
    authenticated,
    required TResult Function(String? errorMessage) unauthenticated,
    required TResult Function(String errorMessage) sessionRestoreFailed,
  }) {
    return sessionRestoreFailed(errorMessage);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checkingSession,
    TResult? Function()? authenticating,
    TResult? Function(String token, String role, UserMetadata user)?
    authenticated,
    TResult? Function(String? errorMessage)? unauthenticated,
    TResult? Function(String errorMessage)? sessionRestoreFailed,
  }) {
    return sessionRestoreFailed?.call(errorMessage);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checkingSession,
    TResult Function()? authenticating,
    TResult Function(String token, String role, UserMetadata user)?
    authenticated,
    TResult Function(String? errorMessage)? unauthenticated,
    TResult Function(String errorMessage)? sessionRestoreFailed,
    required TResult orElse(),
  }) {
    if (sessionRestoreFailed != null) {
      return sessionRestoreFailed(errorMessage);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthInitial value) initial,
    required TResult Function(CheckingSession value) checkingSession,
    required TResult Function(Authenticating value) authenticating,
    required TResult Function(Authenticated value) authenticated,
    required TResult Function(Unauthenticated value) unauthenticated,
    required TResult Function(SessionRestoreFailed value) sessionRestoreFailed,
  }) {
    return sessionRestoreFailed(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthInitial value)? initial,
    TResult? Function(CheckingSession value)? checkingSession,
    TResult? Function(Authenticating value)? authenticating,
    TResult? Function(Authenticated value)? authenticated,
    TResult? Function(Unauthenticated value)? unauthenticated,
    TResult? Function(SessionRestoreFailed value)? sessionRestoreFailed,
  }) {
    return sessionRestoreFailed?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthInitial value)? initial,
    TResult Function(CheckingSession value)? checkingSession,
    TResult Function(Authenticating value)? authenticating,
    TResult Function(Authenticated value)? authenticated,
    TResult Function(Unauthenticated value)? unauthenticated,
    TResult Function(SessionRestoreFailed value)? sessionRestoreFailed,
    required TResult orElse(),
  }) {
    if (sessionRestoreFailed != null) {
      return sessionRestoreFailed(this);
    }
    return orElse();
  }
}

abstract class SessionRestoreFailed implements AuthState {
  const factory SessionRestoreFailed({required final String errorMessage}) =
      _$SessionRestoreFailedImpl;

  String get errorMessage;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SessionRestoreFailedImplCopyWith<_$SessionRestoreFailedImpl>
  get copyWith => throw _privateConstructorUsedError;
}
