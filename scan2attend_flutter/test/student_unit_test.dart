import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:scan2attend_flutter/features/student/data/models/student_dashboard_model.dart';
import 'package:scan2attend_flutter/features/student/data/models/student_response.dart';
import 'package:scan2attend_flutter/features/student/data/models/mark_attendance_request.dart';
import 'package:scan2attend_flutter/features/student/data/models/attendance_response.dart';
import 'package:scan2attend_flutter/features/student/data/models/attendance_history_page_model.dart';
import 'package:scan2attend_flutter/features/student/presentation/providers/student_dashboard_provider.dart';
import 'package:scan2attend_flutter/features/student/presentation/providers/attendance_history_provider.dart';
import 'package:scan2attend_flutter/features/student/presentation/providers/qr_scanner_provider.dart';
import 'package:scan2attend_flutter/features/student/data/repositories/student_repository_impl.dart';
import 'package:scan2attend_flutter/features/student/domain/repositories/student_repository.dart';

class FakeStudentRepository implements StudentRepository {
  bool shouldFail = false;
  
  final mockProfile = const StudentInfoModel(
    studentId: 1,
    studentName: 'Alice Smith',
    registerNumber: 'REG001',
    department: 'CSE',
    course: 'BTech',
    semester: 'S3',
    section: 'A',
  );

  final mockStats = const AttendanceSummaryModel(
    overallAttendancePercentage: 90.0,
    presentCount: 9,
    absentCount: 1,
    lateCount: 0,
    classesAttended: 9,
    totalClasses: 10,
    attendanceStatus: 'Good',
  );

  final mockAcademic = const AcademicInfoModel(
    currentSemester: 'S3',
    department: 'CSE',
    course: 'BTech',
    academicYear: '2026',
    advisorName: 'Dr. Jenkins',
  );

  final mockStatsModel = const DashboardStatisticsModel(
    currentSemester: 'S3',
    todayClassesCount: 1,
    todayAttendanceCount: 1,
    overallPercentage: 90.0,
    pendingAttendanceCount: 0,
  );

  @override
  Future<StudentDashboardModel> getDashboard() async {
    if (shouldFail) {
      throw Exception('Dashboard fetch failed');
    }
    return StudentDashboardModel(
      profile: mockProfile,
      statistics: mockStats,
      todayClasses: [],
      recentAttendance: [],
      upcomingClasses: [],
      academicInfo: mockAcademic,
      notifications: [],
      unreadNotificationCount: 0,
      dashboardStats: mockStatsModel,
      quickActions: [],
    );
  }

  @override
  Future<StudentResponseModel> getStudentProfile() async {
    if (shouldFail) {
      throw Exception('Profile fetch failed');
    }
    return const StudentResponseModel(
      studentId: 1,
      userId: 1,
      registerNumber: 'REG001',
      courseId: 1,
      courseCode: 'BTECH-CSE',
      email: 'student@college.edu',
      firstName: 'Alice',
      lastName: 'Smith',
    );
  }

  @override
  Future<AttendanceHistoryPageModel> getAttendanceHistory({required int page, required int size}) async {
    if (shouldFail) {
      throw Exception('History fetch failed');
    }
    return const AttendanceHistoryPageModel(
      content: [
        AttendanceResponseModel(
          attendanceId: 1,
          sessionId: 1,
          studentId: 1,
          studentName: 'Alice Smith',
          registerNumber: 'REG001',
          courseName: 'BTech',
          sectionName: 'A',
          semesterName: 'S3',
          academicYearLabel: '2026',
          facultyName: 'Dr. Jenkins',
          subjectCode: 'CSE301',
          subjectName: 'DSA',
          attendanceTime: '2026-08-09T10:00:00',
          status: 'PRESENT',
        )
      ],
      last: true,
      totalPages: 1,
      totalElements: 1,
      size: 10,
      number: 0,
      first: true,
      numberOfElements: 1,
      empty: false,
    );
  }

  @override
  Future<AttendanceResponseModel> markAttendance(MarkAttendanceRequestModel request) async {
    if (shouldFail) {
      throw Exception('Invalid QR token');
    }
    return const AttendanceResponseModel(
      attendanceId: 1,
      sessionId: 1,
      studentId: 1,
      studentName: 'Alice Smith',
      registerNumber: 'REG001',
      courseName: 'BTech',
      sectionName: 'A',
      semesterName: 'S3',
      academicYearLabel: '2026',
      facultyName: 'Dr. Jenkins',
      subjectCode: 'CSE301',
      subjectName: 'DSA',
      attendanceTime: '2026-08-09T10:00:00',
      status: 'PRESENT',
    );
  }
}

void main() {
  group('Student Models Serialization Tests', () {
    test('StudentInfoModel JSON Serialization', () {
      const info = StudentInfoModel(
        studentId: 1,
        studentName: 'Alice Smith',
        registerNumber: 'REG001',
        department: 'CSE',
        course: 'BTech',
        semester: 'S3',
        section: 'A',
      );
      final json = info.toJson();
      expect(json['studentName'], 'Alice Smith');

      final info2 = StudentInfoModel.fromJson(json);
      expect(info2.registerNumber, 'REG001');
    });

    test('MarkAttendanceRequestModel JSON Serialization', () {
      const req = MarkAttendanceRequestModel(qrToken: 'test-token');
      final json = req.toJson();
      expect(json['qrToken'], 'test-token');
    });

    test('AttendanceResponseModel JSON Serialization', () {
      const resp = AttendanceResponseModel(
        attendanceId: 1,
        sessionId: 2,
        studentId: 3,
        studentName: 'Alice',
        registerNumber: 'REG001',
        courseName: 'BTech',
        sectionName: 'A',
        semesterName: 'S3',
        academicYearLabel: '2026',
        facultyName: 'Dr. Turing',
        subjectCode: 'CS101',
        subjectName: 'Intro',
        attendanceTime: '2026-08-09T10:00:00',
        status: 'PRESENT',
      );
      final json = resp.toJson();
      expect(json['subjectName'], 'Intro');
      expect(json['status'], 'PRESENT');
    });
  });

  group('Student States Provider Tests', () {
    late FakeStudentRepository fakeRepo;
    late ProviderContainer container;

    setUp(() {
      fakeRepo = FakeStudentRepository();
      container = ProviderContainer(
        overrides: [
          studentRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('StudentDashboardProvider fetches successfully', () async {
      await container.read(studentDashboardProvider.notifier).fetchDashboard();
      final dashboardState = container.read(studentDashboardProvider);
      expect(dashboardState.requireValue.profile.studentName, 'Alice Smith');
    });

    test('StudentProfileProvider fetches profile successfully', () async {
      final profile = await container.read(studentProfileProvider.future);
      expect(profile.firstName, 'Alice');
      expect(profile.registerNumber, 'REG001');
    });

    test('AttendanceHistoryProvider initial, loading, page filters', () async {
      final notifier = container.read(attendanceHistoryProvider.notifier);
      expect(container.read(attendanceHistoryProvider).allRecords, isEmpty);

      await notifier.fetchHistory();
      final state = container.read(attendanceHistoryProvider);
      expect(state.allRecords.length, 1);
      expect(state.filteredRecords.length, 1);

      // Apply Filter
      notifier.setFilter('ABSENT');
      expect(container.read(attendanceHistoryProvider).filteredRecords, isEmpty);

      notifier.setFilter('PRESENT');
      expect(container.read(attendanceHistoryProvider).filteredRecords.length, 1);
    });

    test('QRScannerProvider mark attendance success state flows', () async {
      final notifier = container.read(qRScannerProvider.notifier);
      expect(container.read(qRScannerProvider), const QRScannerState.idle());

      final future = notifier.submitQRToken('valid-token');
      expect(container.read(qRScannerProvider), const QRScannerState.submitting());

      await future;
      final state = container.read(qRScannerProvider);
      expect(state, isA<QRScannerState>());
      state.maybeWhen(
        success: (response) {
          expect(response.status, 'PRESENT');
          expect(response.subjectName, 'DSA');
        },
        orElse: () => fail('Expected success state'),
      );
    });

    test('QRScannerProvider mark attendance error state flows', () async {
      fakeRepo.shouldFail = true;
      final notifier = container.read(qRScannerProvider.notifier);

      await notifier.submitQRToken('invalid-token');
      final state = container.read(qRScannerProvider);
      state.maybeWhen(
        failure: (errMsg) {
          expect(errMsg, contains('Invalid QR token'));
        },
        orElse: () => fail('Expected failure state'),
      );
    });
  });
}
