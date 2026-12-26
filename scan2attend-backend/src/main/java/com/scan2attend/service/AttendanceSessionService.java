package com.scan2attend.service;

import com.scan2attend.dto.request.AttendanceSessionRequest;
import com.scan2attend.dto.response.AttendanceSessionResponse;
import com.scan2attend.dto.response.AttendanceSessionStatisticsResponse;
import com.scan2attend.dto.response.AttendanceCountResponse;

import java.util.List;

public interface AttendanceSessionService {
    AttendanceSessionResponse createAttendanceSession(AttendanceSessionRequest request);
    AttendanceSessionResponse getAttendanceSessionById(Long sessionId);
    List<AttendanceSessionResponse> getMyAttendanceSessions();
    List<AttendanceSessionResponse> getMyTodaySessions();
    AttendanceSessionStatisticsResponse getMySessionStatistics();
    AttendanceSessionResponse getMyActiveSession();
    AttendanceSessionResponse closeAttendanceSession(Long sessionId);
    String getSessionStatus(Long sessionId);
    AttendanceCountResponse getAttendanceCount(Long sessionId);
    byte[] generateQrCodeImage(Long sessionId) throws Exception;

    List<AttendanceSessionResponse> getAttendanceSessionsByFaculty(Long facultyId);
    List<AttendanceSessionResponse> getSessionsByAllocation(Long allocationId);
    List<AttendanceSessionResponse> getSessionsByAcademicYear(Long academicYearId);
}
