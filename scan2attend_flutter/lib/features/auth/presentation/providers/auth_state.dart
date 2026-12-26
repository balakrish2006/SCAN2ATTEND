import 'package:freezed_annotation/freezed_annotation.dart';
import '../../data/models/user_metadata.dart';

part 'auth_state.freezed.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = AuthInitial;
  const factory AuthState.checkingSession() = CheckingSession;
  const factory AuthState.authenticating() = Authenticating;
  const factory AuthState.authenticated({
    required String token,
    required String role,
    required UserMetadata user,
  }) = Authenticated;
  const factory AuthState.unauthenticated({String? errorMessage}) = Unauthenticated;
  const factory AuthState.sessionRestoreFailed({required String errorMessage}) = SessionRestoreFailed;
}
