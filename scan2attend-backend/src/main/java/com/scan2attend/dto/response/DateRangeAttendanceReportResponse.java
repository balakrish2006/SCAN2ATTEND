package com.scan2attend.dto.response;

import lombok.*;
import java.time.LocalDate;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DateRangeAttendanceReportResponse {
    private LocalDate startDate;
    private LocalDate endDate;
    private long totalSessions;
    private long totalStudents;
    private double averageAttendancePercentage;
}
