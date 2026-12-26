package com.scan2attend.dto.response;

import lombok.*;
import java.util.List;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AdminDashboardResponse {
    private AdminInfoDTO profile;
    private List<AdminSummaryCardDTO> summaryCards;
    private AdminAttendanceSummaryDTO todaySummary;
    private List<AdminActiveQRSessionDTO> activeSessions;
    private List<AdminDepartmentStatisticsDTO> departments;
    private List<AdminFacultyOverviewDTO> facultyOverview;
    private AdminStudentOverviewDTO studentOverview;
    private List<AdminRecentActivityDTO> recentActivities;
    private List<AdminNotificationDTO> notifications;
    private AdminAnalyticsDTO analytics;
    private List<AdminQuickActionDTO> quickActions;
    private AdminSystemInfoDTO systemInfo;
}
