package com.scan2attend.mapper;

import com.scan2attend.dto.request.AttendanceRecordRequest;
import com.scan2attend.dto.response.AttendanceRecordResponse;
import com.scan2attend.entity.AttendanceRecord;
import org.springframework.stereotype.Component;

@Component
public class AttendanceRecordMapper {

    public AttendanceRecordResponse toResponse(AttendanceRecord record) {
        if (record == null) return null;
        String studentName = "";
        String registerNumber = "";
        if (record.getStudent() != null) {
            registerNumber = record.getStudent().getRegisterNumber();
            if (record.getStudent().getUser() != null) {
                studentName = record.getStudent().getUser().getFirstName() + " " +
                        (record.getStudent().getUser().getLastName() != null ? record.getStudent().getUser().getLastName() : "");
                studentName = studentName.trim();
            }
        }

        return AttendanceRecordResponse.builder()
                .attendanceId(record.getAttendanceId())
                .sessionId(record.getAttendanceSession() != null ? record.getAttendanceSession().getSessionId() : null)
                .studentId(record.getStudent() != null ? record.getStudent().getStudentId() : null)
                .studentName(studentName)
                .registerNumber(registerNumber)
                .attendanceTime(record.getAttendanceTime())
                .status(record.getStatus())
                .build();
    }

    public AttendanceRecord toEntity(AttendanceRecordRequest request) {
        if (request == null) return null;
        return AttendanceRecord.builder()
                .attendanceTime(request.getAttendanceTime())
                .status(request.getStatus())
                .build();
    }

    public void updateEntity(AttendanceRecordRequest request, AttendanceRecord record) {
        if (request == null || record == null) return;
        record.setAttendanceTime(request.getAttendanceTime());
        record.setStatus(request.getStatus());
    }
}
