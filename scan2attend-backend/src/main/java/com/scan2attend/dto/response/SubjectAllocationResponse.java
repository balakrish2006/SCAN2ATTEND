package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class SubjectAllocationResponse {
    private Long allocationId;
    private Long subjectId;
    private String subjectCode;
    private String subjectName;
    private Long facultyId;
    private String facultyName;
    private Long academicYearId;
    private String academicYearLabel;
    private Long sectionId;
    private String sectionName;
}
