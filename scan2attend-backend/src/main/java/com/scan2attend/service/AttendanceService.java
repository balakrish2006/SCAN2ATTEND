package com.scan2attend.service;

import com.scan2attend.dto.request.*;
import com.scan2attend.dto.response.*;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import java.util.List;

public interface AttendanceService {
    AttendanceResponse markAttendance(MarkAttendanceRequest request);
    Page<AttendanceResponse> getMyAttendanceHistory(Pageable pageable);
    List<AttendanceResponse> getMyTodayAttendance();
    List<AttendanceResponse> getAttendanceBySession(Long sessionId);
    AttendanceSummaryResponse getSessionSummary(Long sessionId);
    List<AttendanceResponse> getPresentStudents(Long sessionId);
    List<AttendanceResponse> getAbsentStudents(Long sessionId);
    AttendanceResponse getStudentAttendanceInSession(Long sessionId, Long studentId);
    AttendanceResponse markManualAttendance(Long sessionId, ManualAttendanceRequest request);
}
