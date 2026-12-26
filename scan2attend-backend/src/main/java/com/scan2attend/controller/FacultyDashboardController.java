package com.scan2attend.controller;

import com.scan2attend.dto.response.*;
import com.scan2attend.service.FacultyDashboardService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/faculty/dashboard")
@RequiredArgsConstructor
@Validated
public class FacultyDashboardController {

    private final FacultyDashboardService facultyDashboardService;

    /**
     * GET /api/faculty/dashboard is the primary endpoint used by the mobile application.
     * The remaining endpoints provide partial dashboard data for lightweight refresh scenarios.
     */
    @GetMapping
    public ResponseEntity<ApiResponse<FacultyDashboardResponse>> getDashboard() {
        FacultyDashboardResponse dashboard = facultyDashboardService.getDashboard();
        return ResponseEntity.ok(
                ApiResponse.<FacultyDashboardResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Faculty dashboard information fetched successfully.")
                        .data(dashboard)
                        .build()
        );
    }

    @GetMapping("/today")
    public ResponseEntity<ApiResponse<FacultyTodayDashboardResponse>> getTodayDashboard() {
        FacultyTodayDashboardResponse today = facultyDashboardService.getTodayDashboard();
        return ResponseEntity.ok(
                ApiResponse.<FacultyTodayDashboardResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Today's dashboard schedule fetched successfully.")
                        .data(today)
                        .build()
        );
    }

    @GetMapping("/active-session")
    public ResponseEntity<ApiResponse<FacultyActiveSessionResponse>> getActiveSessionSummary() {
        FacultyActiveSessionResponse active = facultyDashboardService.getActiveSessionSummary();
        return ResponseEntity.ok(
                ApiResponse.<FacultyActiveSessionResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Active attendance session summary fetched successfully.")
                        .data(active)
                        .build()
        );
    }

    @GetMapping("/subjects")
    public ResponseEntity<ApiResponse<List<FacultySubjectDashboardResponse>>> getMySubjects() {
        List<FacultySubjectDashboardResponse> subjects = facultyDashboardService.getMySubjects();
        return ResponseEntity.ok(
                ApiResponse.<List<FacultySubjectDashboardResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Subjects list fetched successfully.")
                        .data(subjects)
                        .build()
        );
    }

    @GetMapping("/upcoming-classes")
    public ResponseEntity<ApiResponse<List<FacultyUpcomingClassResponse>>> getUpcomingClasses() {
        List<FacultyUpcomingClassResponse> upcoming = facultyDashboardService.getUpcomingClasses();
        return ResponseEntity.ok(
                ApiResponse.<List<FacultyUpcomingClassResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Upcoming classes list fetched successfully.")
                        .data(upcoming)
                        .build()
        );
    }

    @GetMapping("/recent-sessions")
    public ResponseEntity<ApiResponse<List<AttendanceSessionResponse>>> getRecentAttendanceSessions() {
        List<AttendanceSessionResponse> recent = facultyDashboardService.getRecentAttendanceSessions();
        return ResponseEntity.ok(
                ApiResponse.<List<AttendanceSessionResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Recent attendance sessions fetched successfully.")
                        .data(recent)
                        .build()
        );
    }

    @GetMapping("/statistics")
    public ResponseEntity<ApiResponse<FacultyStatisticsResponse>> getStatistics() {
        FacultyStatisticsResponse statistics = facultyDashboardService.getStatistics();
        return ResponseEntity.ok(
                ApiResponse.<FacultyStatisticsResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Dashboard statistics fetched successfully.")
                        .data(statistics)
                        .build()
        );
    }

    @GetMapping("/profile")
    public ResponseEntity<ApiResponse<FacultyProfileSummaryResponse>> getProfileSummary() {
        FacultyProfileSummaryResponse profile = facultyDashboardService.getProfile();
        return ResponseEntity.ok(
                ApiResponse.<FacultyProfileSummaryResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Profile summary fetched successfully.")
                        .data(profile)
                        .build()
        );
    }

    @GetMapping("/notifications")
    public ResponseEntity<ApiResponse<List<FacultyNotificationResponse>>> getNotifications() {
        List<FacultyNotificationResponse> notifications = facultyDashboardService.getNotifications();
        return ResponseEntity.ok(
                ApiResponse.<List<FacultyNotificationResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Dashboard notifications list fetched successfully.")
                        .data(notifications)
                        .build()
        );
    }
}
