package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class MonthlyAttendanceReportResponse {
    private String month;
    private long totalClasses;
    private long presentClasses;
    private long absentClasses;
    private double attendancePercentage;
}
