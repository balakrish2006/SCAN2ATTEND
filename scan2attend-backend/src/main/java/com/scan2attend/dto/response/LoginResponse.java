package com.scan2attend.dto.response;

import com.scan2attend.enums.Role;
import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class LoginResponse {
    private String token;
    private Role role;
    private String message;
    private Long userId;
    private String email;
    private String firstName;
    private String lastName;
}
