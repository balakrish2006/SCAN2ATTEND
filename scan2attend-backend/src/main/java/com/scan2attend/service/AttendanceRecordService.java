package com.scan2attend.service;

import com.scan2attend.dto.request.AttendanceRecordRequest;
import com.scan2attend.dto.request.AttendanceScanRequest;
import com.scan2attend.dto.response.AttendanceRecordResponse;
import com.scan2attend.dto.response.AttendanceScanResponse;
import com.scan2attend.enums.AttendanceStatus;

import java.util.List;

public interface AttendanceRecordService {
    AttendanceScanResponse markAttendance(AttendanceScanRequest request);
    boolean hasStudentAlreadyMarked(Long sessionId, Long studentId);
    List<AttendanceRecordResponse> getAttendanceHistory(Long studentId);
    List<AttendanceRecordResponse> getAttendanceByStudent(Long studentId, Long subjectId);
    List<AttendanceRecordResponse> getAttendanceBySession(Long sessionId);
    double calculateAttendancePercentage(Long studentId, Long subjectId);
    AttendanceRecordResponse createRecord(AttendanceRecordRequest request);
    AttendanceRecordResponse getRecordById(Long id);
    List<AttendanceRecordResponse> getAllRecords();
    AttendanceRecordResponse updateRecordStatus(Long id, AttendanceStatus status);
    void deleteRecord(Long id);
}
