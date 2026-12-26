package com.scan2attend.dto.response;

import com.scan2attend.enums.SessionStatus;
import lombok.*;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AttendanceSessionResponse {
    private Long sessionId;
    private Long allocationId;
    private String subjectCode;
    private String subjectName;
    private String facultyName;
    private LocalDate sessionDate;
    private LocalTime startTime;
    private LocalTime endTime;
    private String qrToken;
    private String qrImageUrl;
    private LocalDateTime expiryTime;
    private SessionStatus status;
}
