import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:scan2attend_flutter/features/admin/data/models/admin_reports_model.dart';
import 'package:scan2attend_flutter/features/admin/domain/repositories/admin_reports_repository.dart';
import 'package:scan2attend_flutter/features/admin/data/repositories/admin_reports_repository_impl.dart';
import 'package:scan2attend_flutter/features/admin/presentation/providers/admin_reports_provider.dart';

class FakeAdminReportsRepository implements AdminReportsRepository {
  bool shouldFail = false;

  final mockStudentReport = const StudentAttendanceReportModel(
    studentId: 1,
    studentName: 'Bala',
    registerNumber: '2026CS901',
    course: 'BSC-CS',
    department: 'BCS',
    semester: 'Semester 3',
    section: 'A',
    academicYear: '2026-2027',
    totalClasses: 10,
    presentClasses: 8,
    absentClasses: 2,
    excusedClasses: 0,
    attendancePercentage: 80.0,
  );

  final mockFacultyReport = const FacultyAttendanceReportModel(
    facultyId: 1,
    facultyName: 'Alan Turing',
    totalSessions: 12,
    totalStudents: 32,
    averageAttendancePercentage: 88.5,
    totalSubjects: 3,
  );

  final mockSubjectReport = const SubjectAttendanceReportModel(
    subjectId: 1,
    subjectCode: 'CS301',
    subjectName: 'Data Structures',
    facultyName: 'Alan Turing',
    totalClasses: 15,
    presentClasses: 12,
    absentClasses: 3,
    attendancePercentage: 80.0,
  );

  final mockCourseReport = const CourseAttendanceReportModel(
    courseId: 1,
    courseName: 'Bachelor of Computer Science',
    totalStudents: 45,
    totalSessions: 30,
    averageAttendancePercentage: 85.0,
  );

  final mockDepartmentReport = const DepartmentAttendanceReportModel(
    departmentId: 1,
    departmentName: 'Computer Science',
    totalCourses: 3,
    totalStudents: 120,
    totalFaculty: 8,
    averageAttendancePercentage: 82.3,
  );

  final mockAcademicYearReport = const AcademicYearAttendanceReportModel(
    academicYearId: 1,
    academicYearName: '2026-2027',
    totalSessions: 120,
    totalStudents: 150,
    averageAttendancePercentage: 84.1,
  );

  final mockDateRangeReport = const DateRangeAttendanceReportModel(
    startDate: '2026-08-01',
    endDate: '2026-08-16',
    totalSessions: 25,
    totalStudents: 45,
    averageAttendancePercentage: 86.4,
  );

  final mockSessionSummary = const AttendanceSummaryModel(
    totalStudents: 30,
    presentStudents: 25,
    absentStudents: 5,
    excusedStudents: 0,
    attendancePercentage: 83.3,
    sessionStatus: 'CLOSED',
  );

  final mockSession = const AttendanceSessionResponseModel(
    sessionId: 1,
    allocationId: 1,
    subjectCode: 'CS301',
    subjectName: 'Data Structures',
    facultyName: 'Alan Turing',
    sessionDate: '2026-08-15',
    startTime: '10:00:00',
    endTime: '11:00:00',
    status: 'CLOSED',
  );

  @override
  Future<StudentAttendanceReportModel> getStudentReport(int studentId) async {
    if (shouldFail) throw Exception('API Failure');
    return mockStudentReport;
  }

  @override
  Future<FacultyAttendanceReportModel> getFacultyReport(int facultyId) async {
    if (shouldFail) throw Exception('API Failure');
    return mockFacultyReport;
  }

  @override
  Future<SubjectAttendanceReportModel> getSubjectReport(int subjectId) async {
    if (shouldFail) throw Exception('API Failure');
    return mockSubjectReport;
  }

  @override
  Future<CourseAttendanceReportModel> getCourseReport(int courseId) async {
    if (shouldFail) throw Exception('API Failure');
    return mockCourseReport;
  }

  @override
  Future<DepartmentAttendanceReportModel> getDepartmentReport(int departmentId) async {
    if (shouldFail) throw Exception('API Failure');
    return mockDepartmentReport;
  }

  @override
  Future<AcademicYearAttendanceReportModel> getAcademicYearReport(int academicYearId) async {
    if (shouldFail) throw Exception('API Failure');
    return mockAcademicYearReport;
  }

  @override
  Future<DateRangeAttendanceReportModel> getDateRangeReport(String startDate, String endDate) async {
    if (shouldFail) throw Exception('API Failure');
    return mockDateRangeReport;
  }

  @override
  Future<AttendanceSummaryModel> getSessionSummary(int sessionId) async {
    if (shouldFail) throw Exception('API Failure');
    return mockSessionSummary;
  }

  @override
  Future<List<AttendanceSessionResponseModel>> getSessionsByAcademicYear(int academicYearId) async {
    if (shouldFail) throw Exception('API Failure');
    return [mockSession];
  }
}

void main() {
  group('Admin Reports Models JSON Parsing Tests', () {
    test('StudentAttendanceReportModel parses successfully', () {
      final json = {
        'studentId': 1,
        'studentName': 'Bala',
        'registerNumber': '2026CS901',
        'course': 'BSC-CS',
        'department': 'BCS',
        'semester': 'Semester 3',
        'section': 'A',
        'academicYear': '2026-2027',
        'totalClasses': 10,
        'presentClasses': 8,
        'absentClasses': 2,
        'excusedClasses': 0,
        'attendancePercentage': 80.0,
      };
      final model = StudentAttendanceReportModel.fromJson(json);
      expect(model.studentName, 'Bala');
      expect(model.attendancePercentage, 80.0);
    });

    test('FacultyAttendanceReportModel parses successfully', () {
      final json = {
        'facultyId': 1,
        'facultyName': 'Alan Turing',
        'totalSessions': 12,
        'totalStudents': 32,
        'averageAttendancePercentage': 88.5,
        'totalSubjects': 3,
      };
      final model = FacultyAttendanceReportModel.fromJson(json);
      expect(model.facultyName, 'Alan Turing');
      expect(model.averageAttendancePercentage, 88.5);
    });

    test('SubjectAttendanceReportModel parses successfully', () {
      final json = {
        'subjectId': 1,
        'subjectCode': 'CS301',
        'subjectName': 'Data Structures',
        'facultyName': 'Alan Turing',
        'totalClasses': 15,
        'presentClasses': 12,
        'absentClasses': 3,
        'attendancePercentage': 80.0,
      };
      final model = SubjectAttendanceReportModel.fromJson(json);
      expect(model.subjectCode, 'CS301');
      expect(model.attendancePercentage, 80.0);
    });

    test('CourseAttendanceReportModel parses successfully', () {
      final json = {
        'courseId': 1,
        'courseName': 'Bachelor of Computer Science',
        'totalStudents': 45,
        'totalSessions': 30,
        'averageAttendancePercentage': 85.0,
      };
      final model = CourseAttendanceReportModel.fromJson(json);
      expect(model.courseName, 'Bachelor of Computer Science');
      expect(model.averageAttendancePercentage, 85.0);
    });

    test('DepartmentAttendanceReportModel parses successfully', () {
      final json = {
        'departmentId': 1,
        'departmentName': 'Computer Science',
        'totalCourses': 3,
        'totalStudents': 120,
        'totalFaculty': 8,
        'averageAttendancePercentage': 82.3,
      };
      final model = DepartmentAttendanceReportModel.fromJson(json);
      expect(model.departmentName, 'Computer Science');
      expect(model.averageAttendancePercentage, 82.3);
    });

    test('AcademicYearAttendanceReportModel parses successfully', () {
      final json = {
        'academicYearId': 1,
        'academicYearName': '2026-2027',
        'totalSessions': 120,
        'totalStudents': 150,
        'averageAttendancePercentage': 84.1,
      };
      final model = AcademicYearAttendanceReportModel.fromJson(json);
      expect(model.academicYearName, '2026-2027');
      expect(model.averageAttendancePercentage, 84.1);
    });

    test('DateRangeAttendanceReportModel parses successfully', () {
      final json = {
        'startDate': '2026-08-01',
        'endDate': '2026-08-16',
        'totalSessions': 25,
        'totalStudents': 45,
        'averageAttendancePercentage': 86.4,
      };
      final model = DateRangeAttendanceReportModel.fromJson(json);
      expect(model.startDate, '2026-08-01');
      expect(model.averageAttendancePercentage, 86.4);
    });

    test('AttendanceSummaryModel parses successfully', () {
      final json = {
        'totalStudents': 30,
        'presentStudents': 25,
        'absentStudents': 5,
        'excusedStudents': 0,
        'attendancePercentage': 83.3,
        'sessionStatus': 'CLOSED',
      };
      final model = AttendanceSummaryModel.fromJson(json);
      expect(model.sessionStatus, 'CLOSED');
      expect(model.attendancePercentage, 83.3);
    });
  });

  group('Admin Reports Riverpod Provider Tests', () {
    late FakeAdminReportsRepository fakeRepo;
    late ProviderContainer container;

    setUp(() {
      fakeRepo = FakeAdminReportsRepository();
      container = ProviderContainer(
        overrides: [
          adminReportsRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('Sets report type and resets state', () {
      container.read(adminReportsProvider.notifier).setReportType(AdminReportType.student);
      final state = container.read(adminReportsProvider);
      expect(state.selectedType, AdminReportType.student);
      expect(state.selectedId, null);
    });

    test('Fails generation when missing selected target', () async {
      container.read(adminReportsProvider.notifier).setReportType(AdminReportType.student);
      await container.read(adminReportsProvider.notifier).generateReport();
      final state = container.read(adminReportsProvider);
      expect(state.reportResult.hasError, true);
    });

    test('Generates Department report successfully', () async {
      container.read(adminReportsProvider.notifier).setReportType(AdminReportType.department);
      container.read(adminReportsProvider.notifier).setSelectedId(1);
      await container.read(adminReportsProvider.notifier).generateReport();
      final state = container.read(adminReportsProvider);
      expect(state.reportResult.hasValue, true);
      expect((state.reportResult.value as DepartmentAttendanceReportModel).departmentName, 'Computer Science');
    });

    test('Generates Student report successfully', () async {
      container.read(adminReportsProvider.notifier).setReportType(AdminReportType.student);
      container.read(adminReportsProvider.notifier).setSelectedId(1);
      await container.read(adminReportsProvider.notifier).generateReport();
      final state = container.read(adminReportsProvider);
      expect(state.reportResult.hasValue, true);
      expect((state.reportResult.value as StudentAttendanceReportModel).studentName, 'Bala');
    });

    test('Validates date range (startDate after endDate)', () async {
      container.read(adminReportsProvider.notifier).setReportType(AdminReportType.dateRange);
      container.read(adminReportsProvider.notifier).setDateRange(
        DateTime.now().add(const Duration(days: 1)),
        DateTime.now(),
      );
      await container.read(adminReportsProvider.notifier).generateReport();
      final state = container.read(adminReportsProvider);
      expect(state.reportResult.hasError, true);
    });

    test('Validates date range (future dates)', () async {
      container.read(adminReportsProvider.notifier).setReportType(AdminReportType.dateRange);
      container.read(adminReportsProvider.notifier).setDateRange(
        DateTime.now().add(const Duration(days: 2)),
        DateTime.now().add(const Duration(days: 5)),
      );
      await container.read(adminReportsProvider.notifier).generateReport();
      final state = container.read(adminReportsProvider);
      expect(state.reportResult.hasError, true);
    });

    test('Generates Date Range report successfully', () async {
      container.read(adminReportsProvider.notifier).setReportType(AdminReportType.dateRange);
      container.read(adminReportsProvider.notifier).setDateRange(
        DateTime.now().subtract(const Duration(days: 5)),
        DateTime.now().subtract(const Duration(minutes: 1)),
      );

      await container.read(adminReportsProvider.notifier).generateReport();
      final state = container.read(adminReportsProvider);
      expect(state.reportResult.hasValue, true);
      expect((state.reportResult.value as DateRangeAttendanceReportModel).totalSessions, 25);

    });


    test('Handles API failure states', () async {
      fakeRepo.shouldFail = true;
      container.read(adminReportsProvider.notifier).setReportType(AdminReportType.student);
      container.read(adminReportsProvider.notifier).setSelectedId(1);
      await container.read(adminReportsProvider.notifier).generateReport();
      final state = container.read(adminReportsProvider);
      expect(state.reportResult.hasError, true);
    });
  });
}
