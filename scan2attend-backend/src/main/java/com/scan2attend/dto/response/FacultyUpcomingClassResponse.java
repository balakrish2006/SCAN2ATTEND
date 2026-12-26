package com.scan2attend.dto.response;

import lombok.*;
import java.time.LocalTime;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class FacultyUpcomingClassResponse {
    private String subjectCode;
    private String subjectName;
    private String sectionName;
    private LocalTime startTime;
    private String room;
    private long remainingMinutes;
}
