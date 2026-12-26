package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class QuickActionDTO {
    private String title;
    private boolean enabled;
    private String icon;
}
