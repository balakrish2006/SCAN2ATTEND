package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class SubjectResponse {
    private Long subjectId;
    private Long courseId;
    private String courseCode;
    private String subjectName;
    private String subjectCode;
    private Long semesterId;
    private Integer semesterNumber;
}
