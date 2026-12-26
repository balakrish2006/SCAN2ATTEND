package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class StudentAttendanceOverviewResponse {
    private double overallAttendancePercentage;
    private long presentClasses;
    private long absentClasses;
    private long excusedClasses;
    private long totalClasses;
    private int streak;
    private String status;
}
