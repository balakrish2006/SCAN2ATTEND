package com.scan2attend.dto.response;

import lombok.*;
import java.time.LocalTime;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class TodayClassDTO {
    private String subject;
    private String facultyName;
    private String room;
    private LocalTime startTime;
    private LocalTime endTime;
    private String status; // Upcoming, Ongoing, Completed
}
