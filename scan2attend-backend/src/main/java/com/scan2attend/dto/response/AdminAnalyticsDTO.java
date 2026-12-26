package com.scan2attend.dto.response;

import lombok.*;
import java.util.List;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AdminAnalyticsDTO {
    private List<AdminChartPointDTO> attendanceTrend;
    private List<AdminChartPointDTO> departmentAverages;
    private List<AdminChartPointDTO> facultyPerformance;
    private List<AdminChartPointDTO> studentPerformance;
    private List<AdminChartPointDTO> dailyAttendanceGraphData;
}
