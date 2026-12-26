package com.scan2attend.dto.response;

import lombok.*;
import java.time.LocalTime;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class UpcomingClassDTO {
    private String subjectCode;
    private String subjectName;
    private String facultyName;
    private LocalTime startTime;
    private LocalTime endTime;
    private String room;
    private long remainingMinutes;
}
