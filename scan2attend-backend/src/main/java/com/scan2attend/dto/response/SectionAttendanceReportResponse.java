package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class SectionAttendanceReportResponse {
    private Long sectionId;
    private String sectionName;
    private long totalStudents;
    private long totalSessions;
    private double averageAttendancePercentage;
}
