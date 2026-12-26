package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AttendanceSessionStatisticsResponse {
    private long totalSessions;
    private long activeSessions;
    private long closedSessions;
    private long todaySessions;
}
