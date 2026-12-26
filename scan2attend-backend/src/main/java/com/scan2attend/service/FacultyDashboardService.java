package com.scan2attend.service;

import com.scan2attend.dto.response.*;
import java.util.List;

public interface FacultyDashboardService {
    FacultyDashboardResponse getDashboard();
    FacultyTodayDashboardResponse getTodayDashboard();
    FacultyActiveSessionResponse getActiveSessionSummary();
    List<FacultySubjectDashboardResponse> getMySubjects();
    List<FacultyUpcomingClassResponse> getUpcomingClasses();
    List<AttendanceSessionResponse> getRecentAttendanceSessions();
    FacultyStatisticsResponse getStatistics();
    FacultyProfileSummaryResponse getProfile();
    List<FacultyNotificationResponse> getNotifications();
}
