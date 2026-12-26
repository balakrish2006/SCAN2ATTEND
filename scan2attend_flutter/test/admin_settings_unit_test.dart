import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scan2attend_flutter/features/admin/data/models/admin_dashboard_model.dart';
import 'package:scan2attend_flutter/features/admin/data/repositories/admin_repository_impl.dart';
import 'package:scan2attend_flutter/features/admin/domain/repositories/admin_repository.dart';
import 'package:scan2attend_flutter/features/admin/presentation/screens/admin_settings_screen.dart';
import 'package:scan2attend_flutter/features/auth/presentation/providers/auth_notifier.dart';
import 'package:scan2attend_flutter/features/auth/presentation/providers/auth_state.dart';
import 'package:scan2attend_flutter/features/auth/data/models/user_metadata.dart';

class FakeAdminSettingsRepository implements AdminRepository {
  final mockProfile = const AdminInfoModel(
    adminName: 'Settings Admin User',
    role: 'ADMIN',
    department: 'Administration',
    email: 'admin_settings@college.edu',
  );

  final mockSystem = const AdminSystemInfoModel(
    currentAcademicYear: '2026-2027',
    currentSemester: 'Even Semester',
    activeQrSessionsCount: 0,
    databaseConnectivity: true,
    appVersion: 'v1.0.0-TEST',
    serverTime: '2026-08-17T22:00:00',
    totalExportsCount: 12,
    availableReportsCount: 1,
  );

  @override
  Future<AdminDashboardModel> getDashboard() async {
    return AdminDashboardModel(
      profile: mockProfile,
      summaryCards: [],
      todaySummary: const AdminAttendanceSummaryModel(
        studentsPresent: 10,
        studentsAbsent: 2,
        lateEntries: 0,
        attendancePercentage: 83.3,
        activeSessions: 0,
        completedSessions: 1,
      ),
      activeSessions: [],
      departments: [
        const AdminDepartmentStatisticsModel(
          departmentName: 'Computer Science',
          studentCount: 15,
          facultyCount: 2,
          attendancePercentage: -1.0, // Sentinel value for no attendance data
          activeSessions: 0,
          lowAttendanceStudentsCount: 0,
          completedSessionsToday: 0,
        ),
      ],
      facultyOverview: [],
      studentOverview: const AdminStudentOverviewModel(
        lowAttendanceStudentsCount: 0,
        topAttendanceStudentsCount: 0,
        absentTodayCount: 0,
        newRegistrationsCount: 0,
        inactiveStudentsCount: 0,
        studentsOnLeaveCount: 0,
      ),
      recentActivities: [],
      notifications: [],
      analytics: const AdminAnalyticsModel(
        attendanceTrend: [],
        departmentAverages: [
          AdminChartPointModel(xLabel: 'Computer Science', value: -1.0),
        ],
        facultyPerformance: [],
        studentPerformance: [],
        dailyAttendanceGraphData: [],
      ),
      quickActions: [],
      systemInfo: mockSystem,
    );
  }
}

class MockAuthNotifier extends AutoDisposeNotifier<AuthState> with Mock implements AuthNotifier {}

void main() {
  group('Admin System Settings & Dynamic Trend Tests', () {
    test('AdminDepartmentStatisticsModel handles sentinel value for no attendance data', () {
      const stats = AdminDepartmentStatisticsModel(
        departmentName: 'CS',
        studentCount: 10,
        facultyCount: 1,
        attendancePercentage: -1.0,
        activeSessions: 0,
        lowAttendanceStudentsCount: 0,
        completedSessionsToday: 0,
      );
      expect(stats.attendancePercentage, -1.0);
    });

    testWidgets('AdminSettingsScreen renders system settings details and fires logout', (tester) async {
      final fakeRepo = FakeAdminSettingsRepository();
      final mockAuth = MockAuthNotifier();

      // ignore: invalid_use_of_visible_for_overriding_member
      when(() => mockAuth.build()).thenReturn(
        const AuthState.authenticated(
          token: 'tok',
          role: 'ADMIN',
          user: UserMetadata(
            userId: 1,
            email: 'admin_settings@college.edu',
            firstName: 'Settings Admin',
            lastName: 'User',
          ),
        ),
      );

      bool logoutCalled = false;
      when(() => mockAuth.logout()).thenAnswer((_) async {
        logoutCalled = true;
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            adminRepositoryProvider.overrideWithValue(fakeRepo),
            authNotifierProvider.overrideWith(() => mockAuth),
          ],
          child: const MaterialApp(
            home: AdminSettingsScreen(),
          ),
        ),
      );

      // Verify progress loader is shown and then data is pumped
      await tester.pump();
      await tester.pumpAndSettle();

      // Assert Application Information
      expect(find.text('Application Name'), findsOneWidget);
      expect(find.text('SCAN2ATTEND'), findsOneWidget);
      expect(find.text('v1.0.0-TEST'), findsOneWidget);
      expect(find.text('Development'), findsOneWidget);

      // Assert Academic Configuration
      expect(find.text('2026-2027'), findsOneWidget);
      expect(find.text('Even Semester'), findsOneWidget);

      // Assert Attendance Configuration
      expect(find.text('Attendance Threshold'), findsOneWidget);
      expect(find.text('75% (Read-only)'), findsOneWidget);

      // Assert Server & Connection Status
      expect(find.text('Connected'), findsOneWidget);
      expect(find.text('2026-08-17T22:00:00'), findsOneWidget);

      // Assert Current Session Info
      expect(find.text('Settings Admin User'), findsOneWidget);
      expect(find.text('admin_settings@college.edu'), findsOneWidget);
      expect(find.text('ADMIN'), findsOneWidget);

      // Find and trigger logout button
      final logoutButton = find.byType(OutlinedButton);
      expect(logoutButton, findsOneWidget);

      await tester.ensureVisible(logoutButton);
      await tester.pumpAndSettle();

      await tester.tap(logoutButton);
      await tester.pumpAndSettle();

      expect(logoutCalled, isTrue);
    });
  });
}
