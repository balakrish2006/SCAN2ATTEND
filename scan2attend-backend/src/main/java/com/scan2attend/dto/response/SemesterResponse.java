package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class SemesterResponse {
    private Long semesterId;
    private Integer semesterNumber;
    private String semesterLabel;
}
