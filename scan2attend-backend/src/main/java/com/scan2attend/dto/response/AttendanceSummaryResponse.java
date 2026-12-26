package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AttendanceSummaryResponse {
    private long totalStudents;
    private long presentStudents;
    private long absentStudents;
    private long excusedStudents;
    private double attendancePercentage;
    private String sessionStatus;
}
