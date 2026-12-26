package com.scan2attend.controller;

import com.scan2attend.dto.request.MarkAttendanceRequest;
import com.scan2attend.dto.request.ManualAttendanceRequest;
import com.scan2attend.dto.response.*;
import com.scan2attend.service.AttendanceService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.Valid;
import jakarta.validation.constraints.Positive;
import java.util.List;

@RestController
@RequestMapping("/api/attendance")
@RequiredArgsConstructor
@Validated
public class AttendanceController {

    private final AttendanceService attendanceService;

    @PostMapping("/mark")
    public ResponseEntity<ApiResponse<AttendanceResponse>> markAttendance(
            @RequestBody @Valid MarkAttendanceRequest request
    ) {
        AttendanceResponse response = attendanceService.markAttendance(request);
        return ResponseEntity.ok(
                ApiResponse.<AttendanceResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Attendance marked successfully.")
                        .data(response)
                        .build()
        );
    }

    @GetMapping("/my/history")
    public ResponseEntity<ApiResponse<Page<AttendanceResponse>>> getMyAttendanceHistory(Pageable pageable) {
        Page<AttendanceResponse> response = attendanceService.getMyAttendanceHistory(pageable);
        return ResponseEntity.ok(
                ApiResponse.<Page<AttendanceResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Attendance history fetched successfully.")
                        .data(response)
                        .build()
        );
    }

    @GetMapping("/my/today")
    public ResponseEntity<ApiResponse<List<AttendanceResponse>>> getMyTodayAttendance() {
        List<AttendanceResponse> response = attendanceService.getMyTodayAttendance();
        return ResponseEntity.ok(
                ApiResponse.<List<AttendanceResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Today's attendance fetched successfully.")
                        .data(response)
                        .build()
        );
    }

    @GetMapping("/session/{sessionId}")
    public ResponseEntity<ApiResponse<List<AttendanceResponse>>> getAttendanceBySession(
            @PathVariable @Positive Long sessionId
    ) {
        List<AttendanceResponse> response = attendanceService.getAttendanceBySession(sessionId);
        return ResponseEntity.ok(
                ApiResponse.<List<AttendanceResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Session attendance records fetched successfully.")
                        .data(response)
                        .build()
        );
    }

    @GetMapping("/session/{sessionId}/summary")
    public ResponseEntity<ApiResponse<AttendanceSummaryResponse>> getSessionSummary(
            @PathVariable @Positive Long sessionId
    ) {
        AttendanceSummaryResponse response = attendanceService.getSessionSummary(sessionId);
        return ResponseEntity.ok(
                ApiResponse.<AttendanceSummaryResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Session attendance summary fetched successfully.")
                        .data(response)
                        .build()
        );
    }

    @GetMapping("/session/{sessionId}/present")
    public ResponseEntity<ApiResponse<List<AttendanceResponse>>> getPresentStudents(
            @PathVariable @Positive Long sessionId
    ) {
        List<AttendanceResponse> response = attendanceService.getPresentStudents(sessionId);
        return ResponseEntity.ok(
                ApiResponse.<List<AttendanceResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Present students fetched successfully.")
                        .data(response)
                        .build()
        );
    }

    @GetMapping("/session/{sessionId}/absent")
    public ResponseEntity<ApiResponse<List<AttendanceResponse>>> getAbsentStudents(
            @PathVariable @Positive Long sessionId
    ) {
        List<AttendanceResponse> response = attendanceService.getAbsentStudents(sessionId);
        return ResponseEntity.ok(
                ApiResponse.<List<AttendanceResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Absent students fetched successfully.")
                        .data(response)
                        .build()
        );
    }

    @GetMapping("/session/{sessionId}/student/{studentId}")
    public ResponseEntity<ApiResponse<AttendanceResponse>> getStudentAttendanceInSession(
            @PathVariable @Positive Long sessionId,
            @PathVariable @Positive Long studentId
    ) {
        AttendanceResponse response = attendanceService.getStudentAttendanceInSession(sessionId, studentId);
        return ResponseEntity.ok(
                ApiResponse.<AttendanceResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Student session attendance fetched successfully.")
                        .data(response)
                        .build()
        );
    }

    @PutMapping("/session/{sessionId}/manual")
    public ResponseEntity<ApiResponse<AttendanceResponse>> markManualAttendance(
            @PathVariable @Positive Long sessionId,
            @RequestBody @Valid ManualAttendanceRequest request
    ) {
        AttendanceResponse response = attendanceService.markManualAttendance(sessionId, request);
        return ResponseEntity.ok(
                ApiResponse.<AttendanceResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Manual attendance marked successfully.")
                        .data(response)
                        .build()
        );
    }

    @GetMapping("/session/{sessionId}/export")
    public ResponseEntity<ApiResponse<String>> exportSessionAttendance(
            @PathVariable @Positive Long sessionId
    ) {
        return ResponseEntity.ok(
                ApiResponse.<String>builder()
                        .success(true)
                        .status(200)
                        .message("Export endpoint placeholder.")
                        .data("Session ID: " + sessionId)
                        .build()
        );
    }
}
