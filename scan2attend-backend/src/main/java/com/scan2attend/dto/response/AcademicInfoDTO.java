package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AcademicInfoDTO {
    private String currentSemester;
    private String department;
    private String course;
    private String academicYear;
    private String advisorName;
}
