package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class StudentSubjectDashboardResponse {
    private Long subjectId;
    private String subjectCode;
    private String subjectName;
    private String facultyName;
    private double attendancePercentage;
    private long presentClasses;
    private long absentClasses;
}
