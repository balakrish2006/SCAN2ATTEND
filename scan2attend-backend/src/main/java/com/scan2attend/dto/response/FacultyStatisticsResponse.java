package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class FacultyStatisticsResponse {
    private long totalSubjects;
    private long totalSessions;
    private long activeSessions;
    private long openSessions;
    private long closedSessions;
    private long todaySessions;
    private long classesThisWeek;
    private long studentsPresentToday;
    private long totalStudentsCovered;
    private double averageAttendancePercentage;
}
