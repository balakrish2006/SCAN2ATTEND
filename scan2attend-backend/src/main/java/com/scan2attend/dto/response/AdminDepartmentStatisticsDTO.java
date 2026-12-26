package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AdminDepartmentStatisticsDTO {
    private String departmentName;
    private long studentCount;
    private long facultyCount;
    private double attendancePercentage;
    private long activeSessions;
    private long lowAttendanceStudentsCount;
    private long completedSessionsToday;
}
