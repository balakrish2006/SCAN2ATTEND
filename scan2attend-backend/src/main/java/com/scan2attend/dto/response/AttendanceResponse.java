package com.scan2attend.dto.response;

import com.scan2attend.enums.AttendanceStatus;
import lombok.*;

import java.time.LocalDateTime;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AttendanceResponse {
    private Long attendanceId;
    private Long sessionId;
    private Long studentId;
    private String studentName;
    private String registerNumber;
    
    // Enriched fields
    private String courseName;
    private String sectionName;
    private String semesterName;
    private String academicYearLabel;
    private String facultyName;
    private String subjectCode;
    private String subjectName;
    
    private LocalDateTime attendanceTime;
    private AttendanceStatus status;
    private String remark;
}
