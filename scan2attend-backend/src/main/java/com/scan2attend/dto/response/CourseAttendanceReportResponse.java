package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CourseAttendanceReportResponse {
    private Long courseId;
    private String courseName;
    private long totalStudents;
    private long totalSessions;
    private double averageAttendancePercentage;
}
