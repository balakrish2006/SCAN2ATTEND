package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AcademicYearResponse {
    private Long academicYearId;
    private Integer startYear;
    private Integer endYear;
    private String label;
    private Boolean isCurrent;
}
