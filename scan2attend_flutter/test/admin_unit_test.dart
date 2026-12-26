import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:scan2attend_flutter/features/admin/data/models/admin_dashboard_model.dart';
import 'package:scan2attend_flutter/features/admin/domain/repositories/admin_repository.dart';
import 'package:scan2attend_flutter/features/admin/data/repositories/admin_repository_impl.dart';
import 'package:scan2attend_flutter/features/admin/presentation/providers/admin_dashboard_provider.dart';

class FakeAdminRepository implements AdminRepository {
  bool shouldFail = false;

  final mockProfile = const AdminInfoModel(
    adminName: 'Super Admin',
    role: 'ADMIN',
    department: 'Administration',
    email: 'admin@college.edu',
  );

  final mockSummary = const AdminAttendanceSummaryModel(
    studentsPresent: 150,
    studentsAbsent: 20,
    lateEntries: 5,
    attendancePercentage: 88.2,
    activeSessions: 2,
    completedSessions: 8,
  );

  final mockSystem = const AdminSystemInfoModel(
    currentAcademicYear: '2026-2027',
    currentSemester: 'Odd Semester',
    activeQrSessionsCount: 2,
    databaseConnectivity: true,
    appVersion: 'v1.0.0-MOCK',
    serverTime: '2026-08-15T00:00:00',
    totalExportsCount: 25,
    availableReportsCount: 3,
  );

  @override
  Future<AdminDashboardModel> getDashboard() async {
    if (shouldFail) {
      throw Exception('Dashboard compilation error');
    }
    return AdminDashboardModel(
      profile: mockProfile,
      summaryCards: [],
      todaySummary: mockSummary,
      activeSessions: [],
      departments: [],
      facultyOverview: [],
      studentOverview: const AdminStudentOverviewModel(
        lowAttendanceStudentsCount: 5,
        topAttendanceStudentsCount: 22,
        absentTodayCount: 15,
        newRegistrationsCount: 2,
        inactiveStudentsCount: 1,
        studentsOnLeaveCount: 0,
      ),
      recentActivities: [],
      notifications: [],
      analytics: const AdminAnalyticsModel(
        attendanceTrend: [],
        departmentAverages: [],
        facultyPerformance: [],
        studentPerformance: [],
        dailyAttendanceGraphData: [],
      ),
      quickActions: [],
      systemInfo: mockSystem,
    );
  }
}

void main() {
  group('Admin Models Serialization Tests', () {
    test('AdminInfoModel JSON Parse', () {
      const model = AdminInfoModel(
        adminName: 'Super Admin',
        role: 'ADMIN',
        department: 'Administration',
        email: 'admin@college.edu',
      );
      final json = model.toJson();
      expect(json['adminName'], 'Super Admin');
      expect(json['role'], 'ADMIN');

      final parsed = AdminInfoModel.fromJson(json);
      expect(parsed.email, 'admin@college.edu');
    });

    test('AdminSummaryCardModel JSON Parse', () {
      const model = AdminSummaryCardModel(title: 'Students', count: 120, icon: 'people');
      final json = model.toJson();
      expect(json['count'], 120);

      final parsed = AdminSummaryCardModel.fromJson(json);
      expect(parsed.title, 'Students');
    });

    test('AdminAttendanceSummaryModel JSON Parse', () {
      const model = AdminAttendanceSummaryModel(
        studentsPresent: 100,
        studentsAbsent: 10,
        lateEntries: 2,
        attendancePercentage: 90.9,
        activeSessions: 1,
        completedSessions: 5,
      );
      final json = model.toJson();
      expect(json['attendancePercentage'], 90.9);

      final parsed = AdminAttendanceSummaryModel.fromJson(json);
      expect(parsed.studentsPresent, 100);
    });
  });

  group('Admin Riverpod Notifier Tests', () {
    late FakeAdminRepository fakeRepo;
    late ProviderContainer container;

    setUp(() {
      fakeRepo = FakeAdminRepository();
      container = ProviderContainer(
        overrides: [
          adminRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('AdminDashboard fetches metrics successfully', () async {
      await container.read(adminDashboardProvider.notifier).fetchDashboard();
      final state = container.read(adminDashboardProvider);
      expect(state.requireValue.profile.adminName, 'Super Admin');
      expect(state.requireValue.systemInfo.appVersion, 'v1.0.0-MOCK');
    });

    test('AdminDashboard handles failure state', () async {
      fakeRepo.shouldFail = true;
      await container.read(adminDashboardProvider.notifier).fetchDashboard();
      final state = container.read(adminDashboardProvider);
      expect(state.hasError, true);
    });
  });
}
