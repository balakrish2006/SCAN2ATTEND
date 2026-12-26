package com.scan2attend.dto.response;

import lombok.*;
import java.time.LocalTime;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class FacultyActiveSessionResponse {
    private Long sessionId;
    private String subjectCode;
    private String subjectName;
    private String sectionName;
    private LocalTime startedAt;
    private long remainingMinutes;
    private long presentStudents;
    private long totalStudents;
    private double attendancePercentage;
}
