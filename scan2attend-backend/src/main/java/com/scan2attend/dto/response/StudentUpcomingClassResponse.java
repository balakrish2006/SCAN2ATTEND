package com.scan2attend.dto.response;

import lombok.*;
import java.time.LocalTime;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class StudentUpcomingClassResponse {
    private String subjectCode;
    private String subjectName;
    private String facultyName;
    private LocalTime startTime;
    private String room;
    private boolean qrAvailable;
    private long remainingMinutes;
}
