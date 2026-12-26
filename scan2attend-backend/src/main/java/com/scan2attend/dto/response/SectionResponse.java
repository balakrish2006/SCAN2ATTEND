package com.scan2attend.dto.response;

import lombok.*;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class SectionResponse {
    private Long sectionId;
    private String sectionName;
    private Long courseId;
    private String courseCode;
}
