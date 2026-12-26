package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class StudentInfoDTO {
    private Long studentId;
    private String studentName;
    private String registerNumber;
    private String department;
    private String course;
    private String semester;
    private String section;
    private String profilePhoto;
}
