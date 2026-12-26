package com.scan2attend.dto.request;

import jakarta.validation.constraints.*;
import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AcademicYearRequest {

    @NotNull(message = "Start year is required")
    private Integer startYear;

    @NotNull(message = "End year is required")
    private Integer endYear;

    @NotBlank(message = "Label is required")
    @Size(max = 20)
    private String label;

    @Builder.Default
    private Boolean isCurrent = false;
}
