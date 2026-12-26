import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:scan2attend_flutter/features/faculty/data/models/faculty_dashboard_model.dart';
import 'package:scan2attend_flutter/features/faculty/data/models/attendance_session_model.dart';
import 'package:scan2attend_flutter/features/faculty/data/models/subject_allocation_model.dart';
import 'package:scan2attend_flutter/features/faculty/data/models/create_session_request.dart';
import 'package:scan2attend_flutter/features/faculty/presentation/providers/faculty_dashboard_provider.dart';
import 'package:scan2attend_flutter/features/faculty/presentation/providers/faculty_session_provider.dart';
import 'package:scan2attend_flutter/features/faculty/domain/repositories/faculty_repository.dart';
import 'package:scan2attend_flutter/features/faculty/data/repositories/faculty_repository_impl.dart';

class FakeFacultyRepository implements FacultyRepository {
  bool shouldFail = false;

  final mockProfile = const FacultyProfileSummaryModel(
    facultyId: 1,
    facultyName: 'Dr. John Miller',
    employeeId: 'EMP001',
    designation: 'Professor',
    departmentName: 'Computer Science',
    email: 'faculty1_cse@college.edu',
  );

  final mockStats = const FacultyStatisticsModel(
    totalSubjects: 3,
    totalSessions: 12,
    activeSessions: 1,
    openSessions: 1,
    closedSessions: 11,
    todaySessions: 2,
    classesThisWeek: 8,
    studentsPresentToday: 45,
    totalStudentsCovered: 120,
    averageAttendancePercentage: 85.5,
  );

  final mockToday = const FacultyTodayDashboardModel(
    totalClasses: 3,
    completedClasses: 1,
    remainingClasses: 2,
  );

  final mockAllocation = const SubjectAllocationModel(
    allocationId: 10,
    subjectId: 101,
    subjectCode: 'CSE401',
    subjectName: 'Compiler Design',
    facultyId: 1,
    facultyName: 'Dr. John Miller',
    academicYearId: 2,
    academicYearLabel: '2026-2027',
    sectionId: 5,
    sectionName: 'CSE-A',
  );

  final mockSession = const AttendanceSessionModel(
    sessionId: 50,
    allocationId: 10,
    subjectCode: 'CSE401',
    subjectName: 'Compiler Design',
    facultyName: 'Dr. John Miller',
    sessionDate: '2026-08-12',
    startTime: '10:00:00',
    endTime: '10:15:00',
    qrToken: 'test-qr-token-1234',
    qrImageUrl: '/api/attendance-sessions/50/qr',
    expiryTime: '2026-08-12T10:15:00',
    status: 'OPEN',
  );

  @override
  Future<FacultyDashboardModel> getDashboard() async {
    if (shouldFail) {
      throw Exception('Dashboard fetch failed');
    }
    return FacultyDashboardModel(
      profile: mockProfile,
      statistics: mockStats,
      today: mockToday,
      activeSession: null,
      upcomingClasses: [],
      subjects: [],
      recentAttendanceSessions: [],
      notifications: [],
      quickActions: [],
    );
  }

  @override
  Future<List<SubjectAllocationModel>> getActiveAllocations() async {
    if (shouldFail) {
      throw Exception('Allocations fetch failed');
    }
    return [mockAllocation];
  }

  @override
  Future<AttendanceSessionModel> getActiveSession() async {
    if (shouldFail) {
      throw Exception('No active session found');
    }
    return mockSession;
  }

  @override
  Future<AttendanceSessionModel> createSession(CreateSessionRequestModel request) async {
    if (shouldFail) {
      throw Exception('Session creation failed');
    }
    return mockSession;
  }

  @override
  Future<AttendanceSessionModel> closeSession(int sessionId) async {
    if (shouldFail) {
      throw Exception('Session close failed');
    }
    return mockSession.copyWith(status: 'CLOSED');
  }

  @override
  Future<Map<String, dynamic>> getAttendanceCount(int sessionId) async {
    if (shouldFail) {
      throw Exception('Failed to get count');
    }
    return {'present': 25, 'total': 30};
  }
}

void main() {
  group('Faculty Models JSON Serialization', () {
    test('FacultyProfileSummaryModel Serialization', () {
      const model = FacultyProfileSummaryModel(
        facultyId: 1,
        facultyName: 'Dr. John Miller',
        employeeId: 'EMP001',
        designation: 'Professor',
        departmentName: 'Computer Science',
        email: 'faculty1_cse@college.edu',
      );
      final json = model.toJson();
      expect(json['facultyName'], 'Dr. John Miller');
      expect(json['email'], 'faculty1_cse@college.edu');

      final model2 = FacultyProfileSummaryModel.fromJson(json);
      expect(model2.employeeId, 'EMP001');
    });

    test('SubjectAllocationModel Serialization', () {
      const model = SubjectAllocationModel(
        allocationId: 10,
        subjectId: 101,
        subjectCode: 'CSE401',
        subjectName: 'Compiler Design',
        facultyId: 1,
        facultyName: 'Dr. John Miller',
        academicYearId: 2,
        academicYearLabel: '2026-2027',
        sectionId: 5,
        sectionName: 'CSE-A',
      );
      final json = model.toJson();
      expect(json['subjectCode'], 'CSE401');

      final model2 = SubjectAllocationModel.fromJson(json);
      expect(model2.sectionName, 'CSE-A');
    });

    test('AttendanceSessionModel Serialization', () {
      const model = AttendanceSessionModel(
        sessionId: 50,
        allocationId: 10,
        subjectCode: 'CSE401',
        subjectName: 'Compiler Design',
        facultyName: 'Dr. John Miller',
        sessionDate: '2026-08-12',
        startTime: '10:00:00',
        endTime: '10:15:00',
        qrToken: 'test-qr-token-1234',
        qrImageUrl: '/api/attendance-sessions/50/qr',
        expiryTime: '2026-08-12T10:15:00',
        status: 'OPEN',
      );
      final json = model.toJson();
      expect(json['qrToken'], 'test-qr-token-1234');
      expect(json['status'], 'OPEN');

      final model2 = AttendanceSessionModel.fromJson(json);
      expect(model2.sessionId, 50);
    });
  });

  group('Faculty Riverpod State Notifiers Tests', () {
    late FakeFacultyRepository fakeRepo;
    late ProviderContainer container;

    setUp(() {
      fakeRepo = FakeFacultyRepository();
      container = ProviderContainer(
        overrides: [
          facultyRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('FacultyDashboardProvider fetches successfully', () async {
      await container.read(facultyDashboardProvider.notifier).fetchDashboard();
      final state = container.read(facultyDashboardProvider);
      expect(state.requireValue.profile.facultyName, 'Dr. John Miller');
      expect(state.requireValue.statistics.totalSessions, 12);
    });

    test('FacultyDashboardProvider failure state transition', () async {
      fakeRepo.shouldFail = true;
      await container.read(facultyDashboardProvider.notifier).fetchDashboard();
      final state = container.read(facultyDashboardProvider);
      expect(state.hasError, true);
    });

    test('ActiveAllocationsProvider future query success', () async {
      final list = await container.read(activeAllocationsProvider.future);
      expect(list.length, 1);
      expect(list[0].subjectCode, 'CSE401');
    });

    test('FacultySessionNotifier session creation success', () async {
      final notifier = container.read(facultySessionProvider.notifier);
      expect(container.read(facultySessionProvider), const FacultySessionState.idle());

      final future = notifier.createSession(10, 15);
      expect(container.read(facultySessionProvider), const FacultySessionState.creating());

      await future;
      final state = container.read(facultySessionProvider);
      state.maybeWhen(
        success: (session) {
          expect(session.sessionId, 50);
          expect(session.qrToken, 'test-qr-token-1234');
        },
        orElse: () => fail('Expected success state'),
      );
    });

    test('FacultySessionNotifier session creation failure', () async {
      fakeRepo.shouldFail = true;
      final notifier = container.read(facultySessionProvider.notifier);

      await notifier.createSession(10, 15);
      final state = container.read(facultySessionProvider);
      state.maybeWhen(
        failure: (msg) {
          expect(msg, contains('Session creation failed'));
        },
        orElse: () => fail('Expected failure state'),
      );
    });
  });
}
