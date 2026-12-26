package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class FacultyAttendanceReportResponse {
    private Long facultyId;
    private String facultyName;
    private long totalSessions;
    private long totalStudents;
    private double averageAttendancePercentage;
    private long totalSubjects;
}
