package com.scan2attend.dto.response;

import lombok.*;
import java.util.List;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class StudentDashboardResponse {
    private StudentInfoDTO profile;
    private AttendanceSummaryDTO statistics;
    private List<TodayClassDTO> todayClasses;
    private List<RecentAttendanceDTO> recentAttendance;
    private ActiveQRSessionDTO activeSession;
    private List<NotificationDTO> notifications;
    private long unreadNotificationCount;
    private DashboardStatisticsDTO dashboardStats;
    private List<QuickActionDTO> quickActions;
    private List<UpcomingClassDTO> upcomingClasses;
    private AcademicInfoDTO academicInfo;
}
