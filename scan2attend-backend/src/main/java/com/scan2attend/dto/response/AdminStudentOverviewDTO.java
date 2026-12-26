package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AdminStudentOverviewDTO {
    private long lowAttendanceStudentsCount;
    private long topAttendanceStudentsCount;
    private long absentTodayCount;
    private long newRegistrationsCount;
    private long inactiveStudentsCount;
    private long studentsOnLeaveCount;
}
