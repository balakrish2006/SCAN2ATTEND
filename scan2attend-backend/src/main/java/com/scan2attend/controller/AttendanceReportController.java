package com.scan2attend.controller;

import com.scan2attend.dto.response.*;
import com.scan2attend.service.AttendanceReportService;
import lombok.RequiredArgsConstructor;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.constraints.Positive;
import java.time.LocalDate;
import java.util.List;

@RestController
@RequestMapping("/api/reports")
@RequiredArgsConstructor
@Validated
public class AttendanceReportController {

    private final AttendanceReportService attendanceReportService;

    @GetMapping("/my")
    public ResponseEntity<ApiResponse<StudentAttendanceReportResponse>> getMyStudentReport() {
        StudentAttendanceReportResponse report = attendanceReportService.getMyStudentReport();
        return ResponseEntity.ok(
                ApiResponse.<StudentAttendanceReportResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Your student attendance report fetched successfully.")
                        .data(report)
                        .build()
        );
    }

    @GetMapping("/my/subjects")
    public ResponseEntity<ApiResponse<List<SubjectAttendanceReportResponse>>> getMyStudentSubjectReport() {
        List<SubjectAttendanceReportResponse> report = attendanceReportService.getMyStudentSubjectReport();
        return ResponseEntity.ok(
                ApiResponse.<List<SubjectAttendanceReportResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Your subject-wise attendance report fetched successfully.")
                        .data(report)
                        .build()
        );
    }

    @GetMapping("/my/monthly")
    public ResponseEntity<ApiResponse<List<MonthlyAttendanceReportResponse>>> getMyStudentMonthlyReport() {
        List<MonthlyAttendanceReportResponse> report = attendanceReportService.getMyStudentMonthlyReport();
        return ResponseEntity.ok(
                ApiResponse.<List<MonthlyAttendanceReportResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Your monthly attendance report fetched successfully.")
                        .data(report)
                        .build()
        );
    }

    @GetMapping("/my/faculty")
    public ResponseEntity<ApiResponse<FacultyAttendanceReportResponse>> getMyFacultyReport() {
        FacultyAttendanceReportResponse report = attendanceReportService.getMyFacultyReport();
        return ResponseEntity.ok(
                ApiResponse.<FacultyAttendanceReportResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Your faculty attendance report fetched successfully.")
                        .data(report)
                        .build()
        );
    }

    @GetMapping("/student/{studentId}")
    public ResponseEntity<ApiResponse<StudentAttendanceReportResponse>> getStudentAttendanceReport(
            @PathVariable @Positive Long studentId
    ) {
        StudentAttendanceReportResponse report = attendanceReportService.getStudentAttendanceReport(studentId);
        return ResponseEntity.ok(
                ApiResponse.<StudentAttendanceReportResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Student attendance report fetched successfully.")
                        .data(report)
                        .build()
        );
    }

    @GetMapping("/student/{studentId}/subjects")
    public ResponseEntity<ApiResponse<List<SubjectAttendanceReportResponse>>> getStudentSubjectAttendance(
            @PathVariable @Positive Long studentId
    ) {
        List<SubjectAttendanceReportResponse> report = attendanceReportService.getStudentSubjectAttendance(studentId);
        return ResponseEntity.ok(
                ApiResponse.<List<SubjectAttendanceReportResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Student subject-wise attendance report fetched successfully.")
                        .data(report)
                        .build()
        );
    }

    @GetMapping("/student/{studentId}/monthly")
    public ResponseEntity<ApiResponse<List<MonthlyAttendanceReportResponse>>> getStudentMonthlyAttendance(
            @PathVariable @Positive Long studentId
    ) {
        List<MonthlyAttendanceReportResponse> report = attendanceReportService.getStudentMonthlyAttendance(studentId);
        return ResponseEntity.ok(
                ApiResponse.<List<MonthlyAttendanceReportResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Student monthly attendance report fetched successfully.")
                        .data(report)
                        .build()
        );
    }

    @GetMapping("/faculty/{facultyId}")
    public ResponseEntity<ApiResponse<FacultyAttendanceReportResponse>> getFacultyAttendanceReport(
            @PathVariable @Positive Long facultyId
    ) {
        FacultyAttendanceReportResponse report = attendanceReportService.getFacultyAttendanceReport(facultyId);
        return ResponseEntity.ok(
                ApiResponse.<FacultyAttendanceReportResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Faculty attendance report fetched successfully.")
                        .data(report)
                        .build()
        );
    }

    @GetMapping("/subject/{subjectId}")
    public ResponseEntity<ApiResponse<SubjectAttendanceReportResponse>> getSubjectAttendanceReport(
            @PathVariable @Positive Long subjectId
    ) {
        SubjectAttendanceReportResponse report = attendanceReportService.getSubjectAttendanceReport(subjectId);
        return ResponseEntity.ok(
                ApiResponse.<SubjectAttendanceReportResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Subject attendance report fetched successfully.")
                        .data(report)
                        .build()
        );
    }

    @GetMapping("/section/{sectionId}")
    public ResponseEntity<ApiResponse<SectionAttendanceReportResponse>> getSectionAttendanceReport(
            @PathVariable @Positive Long sectionId
    ) {
        SectionAttendanceReportResponse report = attendanceReportService.getSectionAttendanceReport(sectionId);
        return ResponseEntity.ok(
                ApiResponse.<SectionAttendanceReportResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Section attendance report fetched successfully.")
                        .data(report)
                        .build()
        );
    }

    @GetMapping("/course/{courseId}")
    public ResponseEntity<ApiResponse<CourseAttendanceReportResponse>> getCourseAttendanceReport(
            @PathVariable @Positive Long courseId
    ) {
        CourseAttendanceReportResponse report = attendanceReportService.getCourseAttendanceReport(courseId);
        return ResponseEntity.ok(
                ApiResponse.<CourseAttendanceReportResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Course attendance report fetched successfully.")
                        .data(report)
                        .build()
        );
    }

    @GetMapping("/department/{departmentId}")
    public ResponseEntity<ApiResponse<DepartmentAttendanceReportResponse>> getDepartmentAttendanceReport(
            @PathVariable @Positive Long departmentId
    ) {
        DepartmentAttendanceReportResponse report = attendanceReportService.getDepartmentAttendanceReport(departmentId);
        return ResponseEntity.ok(
                ApiResponse.<DepartmentAttendanceReportResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Department attendance report fetched successfully.")
                        .data(report)
                        .build()
        );
    }

    @GetMapping("/academic-year/{academicYearId}")
    public ResponseEntity<ApiResponse<AcademicYearAttendanceReportResponse>> getAcademicYearAttendanceReport(
            @PathVariable @Positive Long academicYearId
    ) {
        AcademicYearAttendanceReportResponse report = attendanceReportService.getAcademicYearAttendanceReport(academicYearId);
        return ResponseEntity.ok(
                ApiResponse.<AcademicYearAttendanceReportResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Academic Year attendance report fetched successfully.")
                        .data(report)
                        .build()
        );
    }

    @GetMapping("/date-range")
    public ResponseEntity<ApiResponse<DateRangeAttendanceReportResponse>> getAttendanceReportByDateRange(
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate startDate,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate endDate
    ) {
        DateRangeAttendanceReportResponse report = attendanceReportService.getAttendanceReportByDateRange(startDate, endDate);
        return ResponseEntity.ok(
                ApiResponse.<DateRangeAttendanceReportResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Date range attendance report fetched successfully.")
                        .data(report)
                        .build()
        );
    }
}
