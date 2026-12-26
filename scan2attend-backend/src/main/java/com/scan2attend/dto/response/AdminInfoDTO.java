package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AdminInfoDTO {
    private String adminName;
    private String role;
    private String department;
    private String profilePhoto;
    private String email;
    private String phone;
}
