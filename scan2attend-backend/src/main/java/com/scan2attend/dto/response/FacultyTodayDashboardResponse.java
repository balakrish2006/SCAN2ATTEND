package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class FacultyTodayDashboardResponse {
    private long totalClasses;
    private long completedClasses;
    private long remainingClasses;
    private AttendanceSessionResponse activeAttendanceSession;
    private FacultyUpcomingClassResponse nextClass;
}
