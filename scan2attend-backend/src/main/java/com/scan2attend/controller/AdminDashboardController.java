package com.scan2attend.controller;

import com.scan2attend.dto.response.ApiResponse;
import com.scan2attend.dto.response.AdminDashboardResponse;
import com.scan2attend.service.AdminDashboardService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/admin/dashboard")
@RequiredArgsConstructor
@Validated
public class AdminDashboardController {

    private final AdminDashboardService adminDashboardService;

    /**
     * GET /api/admin/dashboard
     * Returns the complete aggregated landing dashboard for administration view.
     * Accessible strictly to authenticated ROLE_ADMIN.
     */
    @GetMapping
    public ResponseEntity<ApiResponse<AdminDashboardResponse>> getDashboard() {
        AdminDashboardResponse dashboard = adminDashboardService.getDashboard();
        return ResponseEntity.ok(
                ApiResponse.<AdminDashboardResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Admin dashboard information fetched successfully.")
                        .data(dashboard)
                        .build()
        );
    }
}
