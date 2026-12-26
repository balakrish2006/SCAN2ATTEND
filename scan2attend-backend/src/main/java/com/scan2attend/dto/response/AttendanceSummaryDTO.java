package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AttendanceSummaryDTO {
    private double overallAttendancePercentage;
    private long presentCount;
    private long absentCount;
    private long lateCount;
    private long classesAttended;
    private long totalClasses;
    private String attendanceStatus; // Excellent, Good, Warning, Critical
}
