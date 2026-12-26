package com.scan2attend.dto.response;

import lombok.*;
import java.time.LocalDateTime;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AdminSystemInfoDTO {
    private String currentAcademicYear;
    private String currentSemester;
    private long activeQrSessionsCount;
    private boolean databaseConnectivity;
    private String appVersion;
    private LocalDateTime serverTime;
    private long totalExportsCount;
    private long availableReportsCount;
    private String recentExportFormat;
}
