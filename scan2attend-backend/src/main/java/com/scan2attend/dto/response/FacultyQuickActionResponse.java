package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class FacultyQuickActionResponse {
    private String title;
    private boolean enabled;
    private String icon; // "play", "stop", "report", etc.
}
