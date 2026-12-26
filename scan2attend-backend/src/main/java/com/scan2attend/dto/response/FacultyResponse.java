package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class FacultyResponse {
    private Long facultyId;
    private Long userId;
    private String employeeId;
    private Long departmentId;
    private String departmentCode;
    private String designation;
    private String email;
    private String firstName;
    private String lastName;
}
