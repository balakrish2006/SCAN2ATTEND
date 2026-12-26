package com.scan2attend.dto.response;

import lombok.*;
import java.time.LocalDateTime;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ActiveQRSessionDTO {
    private Long sessionId;
    private String subject;
    private String faculty;
    private LocalDateTime expiresAt;
    private boolean canScan;
}
