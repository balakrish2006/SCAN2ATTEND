package com.scan2attend.dto.request;

import jakarta.validation.constraints.*;
import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class SectionRequest {

    @NotBlank(message = "Section name is required")
    @Size(max = 10)
    private String sectionName;

    @NotNull(message = "Course ID is required")
    private Long courseId;
}
