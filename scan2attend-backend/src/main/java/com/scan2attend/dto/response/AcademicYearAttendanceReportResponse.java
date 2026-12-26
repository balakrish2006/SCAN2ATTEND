package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AcademicYearAttendanceReportResponse {
    private Long academicYearId;
    private String academicYearName;
    private long totalSessions;
    private long totalStudents;
    private double averageAttendancePercentage;
}
