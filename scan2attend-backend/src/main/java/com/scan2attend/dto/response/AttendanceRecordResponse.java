package com.scan2attend.dto.response;

import com.scan2attend.enums.AttendanceStatus;
import lombok.*;

import java.time.LocalDateTime;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AttendanceRecordResponse {
    private Long attendanceId;
    private Long sessionId;
    private Long studentId;
    private String studentName;
    private String registerNumber;
    private LocalDateTime attendanceTime;
    private AttendanceStatus status;
}
