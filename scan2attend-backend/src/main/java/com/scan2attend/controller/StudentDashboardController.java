package com.scan2attend.controller;

import com.scan2attend.dto.response.ApiResponse;
import com.scan2attend.dto.response.StudentDashboardResponse;
import com.scan2attend.service.StudentDashboardService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/student/dashboard")
@RequiredArgsConstructor
@Validated
public class StudentDashboardController {

    private final StudentDashboardService studentDashboardService;

    /**
     * GET /api/student/dashboard
     * Returns the complete landing dashboard information of the authenticated student.
     * Enforced under ROLE_STUDENT security role constraints.
     */
    @GetMapping
    public ResponseEntity<ApiResponse<StudentDashboardResponse>> getDashboard() {
        StudentDashboardResponse dashboard = studentDashboardService.getDashboard();
        return ResponseEntity.ok(
                ApiResponse.<StudentDashboardResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Student dashboard information fetched successfully.")
                        .data(dashboard)
                        .build()
        );
    }
}
