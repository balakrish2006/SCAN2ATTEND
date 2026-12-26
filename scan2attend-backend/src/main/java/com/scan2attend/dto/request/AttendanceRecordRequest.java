package com.scan2attend.dto.request;

import com.scan2attend.enums.AttendanceStatus;
import jakarta.validation.constraints.*;
import lombok.*;

import java.time.LocalDateTime;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AttendanceRecordRequest {

    @NotNull(message = "Session ID is required")
    private Long sessionId;

    @NotNull(message = "Student ID is required")
    private Long studentId;

    @NotNull(message = "Attendance time is required")
    private LocalDateTime attendanceTime;

    @Builder.Default
    private AttendanceStatus status = AttendanceStatus.PRESENT;
}
