package com.scan2attend.dto.response;

import com.scan2attend.enums.EnrollmentStatus;
import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class StudentSemesterEnrollmentResponse {
    private Long enrollmentId;
    private Long studentId;
    private String registerNumber;
    private String studentName;
    private Long academicYearId;
    private String academicYearLabel;
    private Long semesterId;
    private Integer semesterNumber;
    private Long sectionId;
    private String sectionName;
    private EnrollmentStatus enrollmentStatus;
}
