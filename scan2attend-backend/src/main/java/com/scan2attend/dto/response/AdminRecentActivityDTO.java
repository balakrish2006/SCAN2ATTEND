package com.scan2attend.dto.response;

import com.scan2attend.enums.ActivityCategory;
import lombok.*;
import java.time.LocalDateTime;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AdminRecentActivityDTO {
    private ActivityCategory category;
    private String title;
    private String description;
    private LocalDateTime time;
    private String user;
    private String priority;
}
