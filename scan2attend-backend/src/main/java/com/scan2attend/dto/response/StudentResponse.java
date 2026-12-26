package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class StudentResponse {
    private Long studentId;
    private Long userId;
    private String registerNumber;
    private Long courseId;
    private String courseCode;
    private String email;
    private String firstName;
    private String lastName;
}
