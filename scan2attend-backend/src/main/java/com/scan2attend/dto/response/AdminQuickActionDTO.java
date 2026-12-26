package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AdminQuickActionDTO {
    private int id;
    private String title;
    private String icon;
    private String route;
    private boolean enabled;
}
