package com.scan2attend.dto.response;

import lombok.*;
import java.util.List;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class FacultyDashboardResponse {
    private FacultyProfileSummaryResponse profile;
    private FacultyStatisticsResponse statistics;
    private FacultyTodayDashboardResponse today;
    private FacultyActiveSessionResponse activeSession;
    private List<FacultyUpcomingClassResponse> upcomingClasses;
    private List<FacultySubjectDashboardResponse> subjects;
    private List<AttendanceSessionResponse> recentAttendanceSessions;
    private List<FacultyNotificationResponse> notifications;
    private List<FacultyQuickActionResponse> quickActions;
}
