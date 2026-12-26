package com.scan2attend.dto.request;

import jakarta.validation.constraints.*;
import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class StudentRequest {

    @NotNull(message = "User ID is required")
    private Long userId;

    @NotBlank(message = "Register number is required")
    @Size(max = 30)
    private String registerNumber;

    @NotNull(message = "Course ID is required")
    private Long courseId;
}
