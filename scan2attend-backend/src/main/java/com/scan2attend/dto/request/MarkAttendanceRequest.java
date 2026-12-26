package com.scan2attend.dto.request;

import jakarta.validation.constraints.NotBlank;
import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class MarkAttendanceRequest {
    @NotBlank(message = "QR Token is required")
    private String qrToken;
}
