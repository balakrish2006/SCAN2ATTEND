package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DashboardStatisticsDTO {
    private String currentSemester;
    private long todayClassesCount;
    private long todayAttendanceCount;
    private double overallPercentage;
    private long pendingAttendanceCount;
}
