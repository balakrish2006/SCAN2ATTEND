import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../app/providers/global_providers.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/unauthorized_event_bus.dart';
import '../../data/models/login_request.dart';
import '../../data/models/user_metadata.dart';
import '../../data/repositories/auth_repository_impl.dart';
import 'auth_state.dart';

part 'auth_notifier.g.dart';

@riverpod
class AuthNotifier extends _$AuthNotifier {
  @override
  AuthState build() {
    final eventBus = ref.watch(unauthorizedEventBusProvider);
    final subscription = eventBus.stream.listen((reason) {
      logoutLocal(errorMessage: reason);
    });
    ref.onDispose(() => subscription.cancel());

    return const AuthState.initial();
  }

  Future<void> restoreSession() async {
    debugPrint('=== restoreSession started ===');
    state = const AuthState.checkingSession();
    final secureStorage = ref.read(secureStorageServiceProvider);

    try {
      debugPrint('=== restoreSession: reading token ===');
      final token = await secureStorage.getToken();
      debugPrint('=== restoreSession: token read completed: $token ===');
      final role = await secureStorage.getRole();
      debugPrint('=== restoreSession: role read completed: $role ===');
      final profileJson = await secureStorage.getUserProfile();
      debugPrint('=== restoreSession: profileJson read completed: $profileJson ===');

      if (token == null || role == null || profileJson == null) {
        state = const AuthState.unauthenticated();
        return;
      }

      final profileMap = jsonDecode(profileJson) as Map<String, dynamic>;
      final user = UserMetadata.fromJson(profileMap);

      // Trigger server verification based on role
      final repository = ref.read(authRepositoryProvider);
      if (role == 'STUDENT') {
        await repository.verifyStudent();
      } else if (role == 'FACULTY') {
        await repository.verifyFaculty();
      } else if (role == 'ADMIN') {
        await repository.verifyAdmin();
      } else {
        throw AuthException(message: 'Unknown user role: $role');
      }

      state = AuthState.authenticated(
        token: token,
        role: role,
        user: user,
      );
    } catch (e) {
      if (e is NetworkException) {
        state = AuthState.sessionRestoreFailed(errorMessage: e.message);
      } else if (e is AuthException) {
        // AuthException indicates invalid session (e.g. 401)
        await logoutLocal(errorMessage: e.message);
      } else {
        // Unexpected or server exceptions: stay in restore failed state to offer retry
        state = AuthState.sessionRestoreFailed(errorMessage: e.toString());
      }
    }
  }

  Future<void> login(String email, String password) async {
    state = const AuthState.authenticating();
    final repository = ref.read(authRepositoryProvider);
    final secureStorage = ref.read(secureStorageServiceProvider);

    try {
      final response = await repository.login(
        LoginRequest(email: email, password: password),
      );

      final user = UserMetadata(
        userId: response.userId,
        email: response.email,
        firstName: response.firstName,
        lastName: response.lastName ?? '',
      );

      final profileJson = jsonEncode(user.toJson());
      
      await secureStorage.saveToken(response.token);
      await secureStorage.saveRole(response.role);
      await secureStorage.saveUserProfile(profileJson);

      state = AuthState.authenticated(
        token: response.token,
        role: response.role,
        user: user,
      );
    } catch (e) {
      String errMsg = 'Login failed. Please try again.';
      if (e is AuthException) {
        errMsg = e.message;
      } else if (e is ValidationException) {
        errMsg = e.message;
      } else if (e is ServerException) {
        errMsg = e.message;
      } else if (e is NetworkException) {
        errMsg = e.message;
      }
      state = AuthState.unauthenticated(errorMessage: errMsg);
    }
  }

  Future<void> logout() async {
    final secureStorage = ref.read(secureStorageServiceProvider);
    final repository = ref.read(authRepositoryProvider);

    try {
      final token = await secureStorage.getToken();
      
      // Perform local cleanup immediately
      state = const AuthState.unauthenticated();
      await secureStorage.clearAuthData();

      // Fire and forget remote logout
      if (token != null && token.isNotEmpty) {
        await repository.logout().catchError((e) {
          // Silent catch to prevent error propagation
        });
      }
    } catch (_) {
      state = const AuthState.unauthenticated();
      await secureStorage.clearAuthData();
    }
  }

  Future<void> logoutLocal({String? errorMessage}) async {
    final secureStorage = ref.read(secureStorageServiceProvider);
    await secureStorage.clearAuthData();
    state = AuthState.unauthenticated(errorMessage: errorMessage);
  }
}
