package com.scan2attend.dto.request;

import jakarta.validation.constraints.*;
import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class SubjectRequest {

    @NotNull(message = "Course ID is required")
    private Long courseId;

    @NotBlank(message = "Subject name is required")
    @Size(max = 100)
    private String subjectName;

    @NotBlank(message = "Subject code is required")
    @Size(max = 20)
    private String subjectCode;

    @NotNull(message = "Semester ID is required")
    private Long semesterId;
}
