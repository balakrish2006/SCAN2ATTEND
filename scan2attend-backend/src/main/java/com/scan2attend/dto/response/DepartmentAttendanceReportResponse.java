package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DepartmentAttendanceReportResponse {
    private Long departmentId;
    private String departmentName;
    private long totalCourses;
    private long totalStudents;
    private long totalFaculty;
    private double averageAttendancePercentage;
}
