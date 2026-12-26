package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class StudentTodayDashboardResponse {
    private long todayAttendanceCount;
    private long todayAbsentCount;
    private long todayClasses;
    private long todaySubjects;
    private AttendanceSessionResponse activeAttendanceSession;
}
