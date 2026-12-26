import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scan2attend_flutter/app/app.dart';
import 'package:scan2attend_flutter/core/storage/secure_storage_service.dart';
import 'package:scan2attend_flutter/app/providers/global_providers.dart';

class FakeSecureStorageService implements SecureStorageService {
  final Map<String, String> _data = {};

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

void main() {
  testWidgets('App startup smoke test - verifies splash screen elements and redirection to login', (WidgetTester tester) async {
    final fakeStorage = FakeSecureStorageService();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          secureStorageServiceProvider.overrideWithValue(fakeStorage),
        ],
        child: const MyApp(),
      ),
    );

    // Verify splash screen elements
    expect(find.byIcon(Icons.camera_enhance_outlined), findsOneWidget);
    expect(find.text('SCAN2ATTEND'), findsOneWidget);
    expect(find.text('Smart Attendance System'), findsOneWidget);

    // Let the async restoreSession finish and GoRouter redirect to /login
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    // Verify redirection to LoginScreen
    expect(find.text('Welcome to SCAN2ATTEND'), findsOneWidget);
    expect(find.text('Sign in to access your dashboard'), findsOneWidget);
  });
}
