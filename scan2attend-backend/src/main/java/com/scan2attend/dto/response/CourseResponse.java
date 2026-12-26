package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CourseResponse {
    private Long courseId;
    private String courseName;
    private String courseCode;
    private Integer durationSemesters;
    private Long departmentId;
    private String departmentName;
}
