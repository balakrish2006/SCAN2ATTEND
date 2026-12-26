package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class StudentAttendanceReportResponse {
    private Long studentId;
    private String studentName;
    private String registerNumber;
    private String course;
    private String department;
    private String semester;
    private String section;
    private String academicYear;
    private long totalClasses;
    private long presentClasses;
    private long absentClasses;
    private long excusedClasses;
    private double attendancePercentage;
}
