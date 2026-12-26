package com.scan2attend.dto.response;

import com.scan2attend.enums.NotificationType;
import lombok.*;
import java.time.LocalDateTime;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class FacultyNotificationResponse {
    private String id;
    private String message;
    private NotificationType type;
    private LocalDateTime timestamp;
}
