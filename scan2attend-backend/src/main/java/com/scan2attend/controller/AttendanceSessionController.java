package com.scan2attend.controller;

import com.scan2attend.dto.request.AttendanceSessionRequest;
import com.scan2attend.dto.response.*;
import com.scan2attend.service.AttendanceSessionService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import jakarta.servlet.http.HttpServletResponse;
import jakarta.validation.Valid;
import jakarta.validation.constraints.Positive;
import java.util.List;

@RestController
@RequestMapping("/api/attendance-sessions")
@RequiredArgsConstructor
@Validated
public class AttendanceSessionController {

    private final AttendanceSessionService attendanceSessionService;

    @PostMapping
    public ResponseEntity<ApiResponse<AttendanceSessionResponse>> createAttendanceSession(
            @RequestBody @Valid AttendanceSessionRequest request
    ) {
        AttendanceSessionResponse response = attendanceSessionService.createAttendanceSession(request);
        return ResponseEntity.status(HttpStatus.CREATED).body(
                ApiResponse.<AttendanceSessionResponse>builder()
                        .success(true)
                        .status(201)
                        .message("Attendance session created successfully.")
                        .data(response)
                        .build()
        );
    }

    @PutMapping("/{sessionId}/close")
    public ResponseEntity<ApiResponse<AttendanceSessionResponse>> closeAttendanceSession(
            @PathVariable @Positive Long sessionId
    ) {
        AttendanceSessionResponse response = attendanceSessionService.closeAttendanceSession(sessionId);
        return ResponseEntity.ok(
                ApiResponse.<AttendanceSessionResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Attendance session closed successfully.")
                        .data(response)
                        .build()
        );
    }

    @GetMapping("/active")
    public ResponseEntity<ApiResponse<AttendanceSessionResponse>> getMyActiveSession() {
        AttendanceSessionResponse response = attendanceSessionService.getMyActiveSession();
        return ResponseEntity.ok(
                ApiResponse.<AttendanceSessionResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Active attendance session fetched successfully.")
                        .data(response)
                        .build()
        );
    }

    @GetMapping("/history")
    public ResponseEntity<ApiResponse<List<AttendanceSessionResponse>>> getMyAttendanceSessions() {
        List<AttendanceSessionResponse> sessions = attendanceSessionService.getMyAttendanceSessions();
        return ResponseEntity.ok(
                ApiResponse.<List<AttendanceSessionResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Attendance session history fetched successfully.")
                        .data(sessions)
                        .build()
        );
    }

    @GetMapping("/today")
    public ResponseEntity<ApiResponse<List<AttendanceSessionResponse>>> getMyTodaySessions() {
        List<AttendanceSessionResponse> sessions = attendanceSessionService.getMyTodaySessions();
        return ResponseEntity.ok(
                ApiResponse.<List<AttendanceSessionResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Today's attendance sessions fetched successfully.")
                        .data(sessions)
                        .build()
        );
    }

    @GetMapping("/statistics")
    public ResponseEntity<ApiResponse<AttendanceSessionStatisticsResponse>> getMySessionStatistics() {
        AttendanceSessionStatisticsResponse stats = attendanceSessionService.getMySessionStatistics();
        return ResponseEntity.ok(
                ApiResponse.<AttendanceSessionStatisticsResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Attendance statistics fetched successfully.")
                        .data(stats)
                        .build()
        );
    }

    @GetMapping("/{sessionId}")
    public ResponseEntity<ApiResponse<AttendanceSessionResponse>> getAttendanceSessionById(
            @PathVariable @Positive Long sessionId
    ) {
        AttendanceSessionResponse session = attendanceSessionService.getAttendanceSessionById(sessionId);
        return ResponseEntity.ok(
                ApiResponse.<AttendanceSessionResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Attendance session fetched successfully.")
                        .data(session)
                        .build()
        );
    }

    @GetMapping("/{sessionId}/qr")
    public void getQrCode(@PathVariable @Positive Long sessionId, HttpServletResponse response) throws Exception {
        byte[] qrBytes = attendanceSessionService.generateQrCodeImage(sessionId);
        response.setContentType("image/png");
        response.getOutputStream().write(qrBytes);
        response.getOutputStream().flush();
    }

    @GetMapping("/{sessionId}/attendance-count")
    public ResponseEntity<ApiResponse<AttendanceCountResponse>> getAttendanceCount(
            @PathVariable @Positive Long sessionId
    ) {
        AttendanceCountResponse response = attendanceSessionService.getAttendanceCount(sessionId);
        return ResponseEntity.ok(
                ApiResponse.<AttendanceCountResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Live attendance count fetched successfully.")
                        .data(response)
                        .build()
        );
    }

    @GetMapping("/allocation/{allocationId}")
    public ResponseEntity<ApiResponse<List<AttendanceSessionResponse>>> getSessionsByAllocation(
            @PathVariable @Positive Long allocationId
    ) {
        List<AttendanceSessionResponse> sessions = attendanceSessionService.getSessionsByAllocation(allocationId);
        return ResponseEntity.ok(
                ApiResponse.<List<AttendanceSessionResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Attendance sessions for allocation fetched successfully.")
                        .data(sessions)
                        .build()
        );
    }

    @GetMapping("/faculty/{facultyId}")
    public ResponseEntity<ApiResponse<List<AttendanceSessionResponse>>> getAttendanceSessionsByFaculty(
            @PathVariable @Positive Long facultyId
    ) {
        List<AttendanceSessionResponse> sessions = attendanceSessionService.getAttendanceSessionsByFaculty(facultyId);
        return ResponseEntity.ok(
                ApiResponse.<List<AttendanceSessionResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Attendance sessions for faculty fetched successfully.")
                        .data(sessions)
                        .build()
        );
    }

    @GetMapping("/academic-year/{academicYearId}")
    public ResponseEntity<ApiResponse<List<AttendanceSessionResponse>>> getSessionsByAcademicYear(
            @PathVariable @Positive Long academicYearId
    ) {
        List<AttendanceSessionResponse> sessions = attendanceSessionService.getSessionsByAcademicYear(academicYearId);
        return ResponseEntity.ok(
                ApiResponse.<List<AttendanceSessionResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Attendance sessions for academic year fetched successfully.")
                        .data(sessions)
                        .build()
        );
    }

    @GetMapping("/{sessionId}/status")
    public ResponseEntity<ApiResponse<String>> getSessionStatus(@PathVariable @Positive Long sessionId) {
        String status = attendanceSessionService.getSessionStatus(sessionId);
        return ResponseEntity.ok(
                ApiResponse.<String>builder()
                        .success(true)
                        .status(200)
                        .message("Session status fetched successfully.")
                        .data(status)
                        .build()
        );
    }
}
