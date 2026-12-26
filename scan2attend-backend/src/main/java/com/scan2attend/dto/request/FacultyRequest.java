package com.scan2attend.dto.request;

import jakarta.validation.constraints.*;
import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class FacultyRequest {

    @NotNull(message = "User ID is required")
    private Long userId;

    @NotBlank(message = "Employee ID is required")
    @Size(max = 30)
    private String employeeId;

    @NotNull(message = "Department ID is required")
    private Long departmentId;

    @Size(max = 50)
    private String designation;
}
