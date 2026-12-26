package com.scan2attend.dto.response;

import lombok.*;
import java.time.LocalDate;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class RecentAttendanceDTO {
    private LocalDate date;
    private String subject;
    private String faculty;
    private String status; // Present, Absent, Late
    private Long sessionId;
}
