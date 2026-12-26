package com.scan2attend.dto.request;

import jakarta.validation.constraints.*;
import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class SemesterRequest {

    @NotNull(message = "Semester number is required")
    @Min(1)
    @Max(12)
    private Integer semesterNumber;

    @NotBlank(message = "Semester label is required")
    @Size(max = 20)
    private String semesterLabel;
}
