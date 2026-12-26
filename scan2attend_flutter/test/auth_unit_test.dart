import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:scan2attend_flutter/features/auth/data/models/login_request.dart';
import 'package:scan2attend_flutter/features/auth/data/models/login_response.dart';
import 'package:scan2attend_flutter/features/auth/data/models/user_metadata.dart';
import 'package:scan2attend_flutter/features/auth/presentation/providers/auth_notifier.dart';
import 'package:scan2attend_flutter/features/auth/presentation/providers/auth_state.dart';
import 'package:scan2attend_flutter/core/storage/secure_storage_service.dart';
import 'package:scan2attend_flutter/app/providers/global_providers.dart';
import 'package:scan2attend_flutter/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:scan2attend_flutter/features/auth/domain/repositories/auth_repository.dart';

class FakeSecureStorage extends SecureStorageService {
  final Map<String, String> _data = {};

  FakeSecureStorage() : super(const FlutterSecureStorage());

  @override
  Future<void> saveToken(String token) async {
    _data['token'] = token;
  }

  @override
  Future<String?> getToken() async {
    return _data['token'];
  }

  @override
  Future<void> saveRole(String role) async {
    _data['role'] = role;
  }

  @override
  Future<String?> getRole() async {
    return _data['role'];
  }

  @override
  Future<void> saveUserProfile(String profileJson) async {
    _data['profile'] = profileJson;
  }

  @override
  Future<String?> getUserProfile() async {
    return _data['profile'];
  }

  @override
  Future<void> clearAuthData() async {
    _data.clear();
  }
}

class FakeAuthRepository implements AuthRepository {
  bool shouldFail = false;
  bool loggedOut = false;

  @override
  Future<LoginResponse> login(LoginRequest request) async {
    if (shouldFail) {
      throw Exception('Invalid credentials');
    }
    return const LoginResponse(
      token: 'test-token',
      role: 'STUDENT',
      message: 'Success',
      userId: 7,
      email: 'student@college.edu',
      firstName: 'Alice',
      lastName: 'Smith',
    );
  }

  @override
  Future<void> logout() async {
    loggedOut = true;
  }

  @override
  Future<Map<String, dynamic>> verifyStudent() async {
    if (shouldFail) {
      throw Exception('Verification failed');
    }
    return {'studentId': 1};
  }

  @override
  Future<Map<String, dynamic>> verifyFaculty() async {
    return {'facultyId': 1};
  }

  @override
  Future<void> verifyAdmin() async {}
}

void main() {
  group('Auth Models JSON Serialization', () {
    test('LoginRequest Serialization', () {
      const req = LoginRequest(email: 'test@test.com', password: 'password');
      final json = req.toJson();
      expect(json['email'], 'test@test.com');
      expect(json['password'], 'password');

      final req2 = LoginRequest.fromJson(json);
      expect(req2.email, 'test@test.com');
      expect(req2.password, 'password');
    });

    test('UserMetadata Serialization', () {
      const meta = UserMetadata(userId: 1, email: 'a@b.com', firstName: 'John', lastName: 'Doe');
      final json = meta.toJson();
      expect(json['userId'], 1);
      expect(json['firstName'], 'John');

      final meta2 = UserMetadata.fromJson(json);
      expect(meta2.lastName, 'Doe');
    });

    test('LoginResponse Serialization', () {
      const resp = LoginResponse(
        token: 'tok',
        role: 'ADMIN',
        message: 'ok',
        userId: 1,
        email: 'a@b.com',
        firstName: 'A',
        lastName: 'B',
      );
      final json = resp.toJson();
      expect(json['token'], 'tok');
      expect(json['role'], 'ADMIN');
    });
  });

  group('AuthNotifier State Management', () {
    late FakeSecureStorage fakeStorage;
    late FakeAuthRepository fakeRepo;
    late ProviderContainer container;

    setUp(() {
      fakeStorage = FakeSecureStorage();
      fakeRepo = FakeAuthRepository();
      container = ProviderContainer(
        overrides: [
          secureStorageServiceProvider.overrideWithValue(fakeStorage),
          authRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('initial state is initial', () {
      expect(container.read(authNotifierProvider), const AuthState.initial());
    });

    test('restoreSession fails when storage is empty', () async {
      await container.read(authNotifierProvider.notifier).restoreSession();
      expect(container.read(authNotifierProvider), const AuthState.unauthenticated());
    });

    test('restoreSession restores session when data exists and verification succeeds', () async {
      await fakeStorage.saveToken('existing-token');
      await fakeStorage.saveRole('STUDENT');
      const user = UserMetadata(userId: 7, email: 'student@college.edu', firstName: 'Alice', lastName: 'Smith');
      await fakeStorage.saveUserProfile(jsonEncode(user.toJson()));

      await container.read(authNotifierProvider.notifier).restoreSession();

      expect(
        container.read(authNotifierProvider),
        const AuthState.authenticated(
          token: 'existing-token',
          role: 'STUDENT',
          user: user,
        ),
      );
    });

    test('login succeeds with correct credentials', () async {
      await container.read(authNotifierProvider.notifier).login('student@college.edu', 'password');

      expect(container.read(authNotifierProvider), isA<Authenticated>());
      final authState = container.read(authNotifierProvider) as Authenticated;
      expect(authState.token, 'test-token');
      expect(authState.role, 'STUDENT');
      expect(authState.user.firstName, 'Alice');

      expect(await fakeStorage.getToken(), 'test-token');
      expect(await fakeStorage.getRole(), 'STUDENT');
    });

    test('login fails with wrong credentials', () async {
      fakeRepo.shouldFail = true;
      await container.read(authNotifierProvider.notifier).login('student@college.edu', 'wrong');

      expect(container.read(authNotifierProvider), isA<Unauthenticated>());
      expect(await fakeStorage.getToken(), isNull);
    });

    test('logout clears storage and transitions state', () async {
      await fakeStorage.saveToken('token');
      await fakeStorage.saveRole('STUDENT');

      await container.read(authNotifierProvider.notifier).logout();

      expect(container.read(authNotifierProvider), const AuthState.unauthenticated());
      expect(await fakeStorage.getToken(), isNull);
      expect(await fakeStorage.getRole(), isNull);
    });
  });
}
