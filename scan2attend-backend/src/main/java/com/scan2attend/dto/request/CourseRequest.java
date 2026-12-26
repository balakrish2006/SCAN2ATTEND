package com.scan2attend.dto.request;

import jakarta.validation.constraints.*;
import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CourseRequest {

    @NotBlank(message = "Course name is required")
    @Size(max = 100)
    private String courseName;

    @NotBlank(message = "Course code is required")
    @Size(max = 20)
    private String courseCode;

    @NotNull(message = "Duration semesters is required")
    @Min(1)
    @Max(12)
    private Integer durationSemesters;

    @NotNull(message = "Department ID is required")
    private Long departmentId;
}
