package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AdminProfileResponse {
    private Long adminId;
    private Long userId;
    private String employeeId;
    private String email;
    private String firstName;
    private String lastName;
}
