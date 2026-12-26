package com.scan2attend.dto.response;

import lombok.*;
import java.time.LocalDateTime;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AdminActiveQRSessionDTO {
    private Long sessionId;
    private String faculty;
    private String subject;
    private String department;
    private LocalDateTime expiryTime;
}
