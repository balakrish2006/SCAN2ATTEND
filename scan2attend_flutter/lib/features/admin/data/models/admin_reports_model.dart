import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_reports_model.freezed.dart';
part 'admin_reports_model.g.dart';

@freezed
class StudentAttendanceReportModel with _$StudentAttendanceReportModel {
  const factory StudentAttendanceReportModel({
    required int studentId,
    required String studentName,
    required String registerNumber,
    required String course,
    required String department,
    required String semester,
    required String section,
    required String academicYear,
    required int totalClasses,
    required int presentClasses,
    required int absentClasses,
    required int excusedClasses,
    required double attendancePercentage,
  }) = _StudentAttendanceReportModel;

  factory StudentAttendanceReportModel.fromJson(Map<String, dynamic> json) =>
      _$StudentAttendanceReportModelFromJson(json);
}

@freezed
class FacultyAttendanceReportModel with _$FacultyAttendanceReportModel {
  const factory FacultyAttendanceReportModel({
    required int facultyId,
    required String facultyName,
    required int totalSessions,
    required int totalStudents,
    required double averageAttendancePercentage,
    required int totalSubjects,
  }) = _FacultyAttendanceReportModel;

  factory FacultyAttendanceReportModel.fromJson(Map<String, dynamic> json) =>
      _$FacultyAttendanceReportModelFromJson(json);
}

@freezed
class SubjectAttendanceReportModel with _$SubjectAttendanceReportModel {
  const factory SubjectAttendanceReportModel({
    required int subjectId,
    required String subjectCode,
    required String subjectName,
    required String facultyName,
    required int totalClasses,
    required int presentClasses,
    required int absentClasses,
    required double attendancePercentage,
  }) = _SubjectAttendanceReportModel;

  factory SubjectAttendanceReportModel.fromJson(Map<String, dynamic> json) =>
      _$SubjectAttendanceReportModelFromJson(json);
}

@freezed
class CourseAttendanceReportModel with _$CourseAttendanceReportModel {
  const factory CourseAttendanceReportModel({
    required int courseId,
    required String courseName,
    required int totalStudents,
    required int totalSessions,
    required double averageAttendancePercentage,
  }) = _CourseAttendanceReportModel;

  factory CourseAttendanceReportModel.fromJson(Map<String, dynamic> json) =>
      _$CourseAttendanceReportModelFromJson(json);
}

@freezed
class DepartmentAttendanceReportModel with _$DepartmentAttendanceReportModel {
  const factory DepartmentAttendanceReportModel({
    required int departmentId,
    required String departmentName,
    required int totalCourses,
    required int totalStudents,
    required int totalFaculty,
    required double averageAttendancePercentage,
  }) = _DepartmentAttendanceReportModel;

  factory DepartmentAttendanceReportModel.fromJson(Map<String, dynamic> json) =>
      _$DepartmentAttendanceReportModelFromJson(json);
}

@freezed
class AcademicYearAttendanceReportModel with _$AcademicYearAttendanceReportModel {
  const factory AcademicYearAttendanceReportModel({
    required int academicYearId,
    required String academicYearName,
    required int totalSessions,
    required int totalStudents,
    required double averageAttendancePercentage,
  }) = _AcademicYearAttendanceReportModel;

  factory AcademicYearAttendanceReportModel.fromJson(Map<String, dynamic> json) =>
      _$AcademicYearAttendanceReportModelFromJson(json);
}

@freezed
class DateRangeAttendanceReportModel with _$DateRangeAttendanceReportModel {
  const factory DateRangeAttendanceReportModel({
    required String startDate,
    required String endDate,
    required int totalSessions,
    required int totalStudents,
    required double averageAttendancePercentage,
  }) = _DateRangeAttendanceReportModel;

  factory DateRangeAttendanceReportModel.fromJson(Map<String, dynamic> json) =>
      _$DateRangeAttendanceReportModelFromJson(json);
}

@freezed
class AttendanceSummaryModel with _$AttendanceSummaryModel {
  const factory AttendanceSummaryModel({
    required int totalStudents,
    required int presentStudents,
    required int absentStudents,
    required int excusedStudents,
    required double attendancePercentage,
    required String sessionStatus,
  }) = _AttendanceSummaryModel;

  factory AttendanceSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$AttendanceSummaryModelFromJson(json);
}

@freezed
class AttendanceSessionResponseModel with _$AttendanceSessionResponseModel {
  const factory AttendanceSessionResponseModel({
    required int sessionId,
    required int allocationId,
    required String subjectCode,
    required String subjectName,
    required String facultyName,
    required String sessionDate,
    required String startTime,
    required String endTime,
    required String status,
  }) = _AttendanceSessionResponseModel;

  factory AttendanceSessionResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AttendanceSessionResponseModelFromJson(json);
}
