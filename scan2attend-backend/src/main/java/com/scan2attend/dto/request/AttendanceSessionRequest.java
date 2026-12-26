package com.scan2attend.dto.request;

import com.scan2attend.enums.SessionStatus;
import jakarta.validation.constraints.*;
import lombok.*;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AttendanceSessionRequest {

    @NotNull(message = "Allocation ID is required")
    private Long allocationId;

    @NotNull(message = "Session date is required")
    private LocalDate sessionDate;

    @NotNull(message = "Start time is required")
    private LocalTime startTime;

    @NotNull(message = "End time is required")
    private LocalTime endTime;

    @Size(max = 255)
    private String qrToken;

    private LocalDateTime expiryTime;

    @Builder.Default
    private SessionStatus status = SessionStatus.OPEN;
}
