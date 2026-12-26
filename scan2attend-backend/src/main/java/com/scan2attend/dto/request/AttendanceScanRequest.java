package com.scan2attend.dto.request;

import jakarta.validation.constraints.*;
import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AttendanceScanRequest {

    @NotNull(message = "Student ID is required")
    private Long studentId;

    @NotBlank(message = "QR Token is required")
    private String qrToken;
}
