package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AdminAttendanceSummaryDTO {
    private long studentsPresent;
    private long studentsAbsent;
    private long lateEntries;
    private double attendancePercentage;
    private long activeSessions;
    private long completedSessions;
}
