package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class FacultySubjectDashboardResponse {
    private Long subjectId;
    private String subjectCode;
    private String subjectName;
    private String sectionName;
    private String courseName;
    private double attendancePercentage;
    private long totalSessions;
}
