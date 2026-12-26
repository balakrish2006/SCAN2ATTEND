package com.scan2attend.service;

import com.scan2attend.dto.response.*;
import java.time.LocalDate;
import java.util.List;

public interface AttendanceReportService {
    // Student context report endpoints (resolving identity internally)
    StudentAttendanceReportResponse getMyStudentReport();
    List<SubjectAttendanceReportResponse> getMyStudentSubjectReport();
    List<MonthlyAttendanceReportResponse> getMyStudentMonthlyReport();

    // Faculty context report endpoints
    FacultyAttendanceReportResponse getMyFacultyReport();

    // Generic lookup report endpoints (restricted appropriately)
    StudentAttendanceReportResponse getStudentAttendanceReport(Long studentId);
    List<SubjectAttendanceReportResponse> getStudentSubjectAttendance(Long studentId);
    List<MonthlyAttendanceReportResponse> getStudentMonthlyAttendance(Long studentId);

    FacultyAttendanceReportResponse getFacultyAttendanceReport(Long facultyId);
    SubjectAttendanceReportResponse getSubjectAttendanceReport(Long subjectId);
    SectionAttendanceReportResponse getSectionAttendanceReport(Long sectionId);
    CourseAttendanceReportResponse getCourseAttendanceReport(Long courseId);
    DepartmentAttendanceReportResponse getDepartmentAttendanceReport(Long departmentId);
    AcademicYearAttendanceReportResponse getAcademicYearAttendanceReport(Long academicYearId);
    DateRangeAttendanceReportResponse getAttendanceReportByDateRange(LocalDate startDate, LocalDate endDate);
}
