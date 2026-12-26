package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AdminFacultyOverviewDTO {
    private String facultyName;
    private String department;
    private long todayClasses;
    private long attendanceSessionsConducted;
    private String status;
    private boolean currentActiveSession;
    private double todayAttendancePercentage;
    private long classesCompleted;
    private long pendingSessions;
}
