package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class FacultyProfileSummaryResponse {
    private Long facultyId;
    private String facultyName;
    private String employeeId;
    private String designation;
    private String departmentName;
    private String email;
    private String phoneNumber;
}
