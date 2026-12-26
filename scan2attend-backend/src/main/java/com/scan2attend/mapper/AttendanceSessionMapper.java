package com.scan2attend.mapper;

import com.scan2attend.dto.request.AttendanceSessionRequest;
import com.scan2attend.dto.response.AttendanceSessionResponse;
import com.scan2attend.entity.AttendanceSession;
import org.springframework.stereotype.Component;

@Component
public class AttendanceSessionMapper {

    public AttendanceSessionResponse toResponse(AttendanceSession session) {
        if (session == null) return null;
        String subjectCode = "";
        String subjectName = "";
        String facultyName = "";
        if (session.getSubjectAllocation() != null) {
            if (session.getSubjectAllocation().getSubject() != null) {
                subjectCode = session.getSubjectAllocation().getSubject().getSubjectCode();
                subjectName = session.getSubjectAllocation().getSubject().getSubjectName();
            }
            if (session.getSubjectAllocation().getFaculty() != null && session.getSubjectAllocation().getFaculty().getUser() != null) {
                facultyName = session.getSubjectAllocation().getFaculty().getUser().getFirstName() + " " +
                        (session.getSubjectAllocation().getFaculty().getUser().getLastName() != null ? session.getSubjectAllocation().getFaculty().getUser().getLastName() : "");
                facultyName = facultyName.trim();
            }
        }

        return AttendanceSessionResponse.builder()
                .sessionId(session.getSessionId())
                .allocationId(session.getSubjectAllocation() != null ? session.getSubjectAllocation().getAllocationId() : null)
                .subjectCode(subjectCode)
                .subjectName(subjectName)
                .facultyName(facultyName)
                .sessionDate(session.getSessionDate())
                .startTime(session.getStartTime())
                .endTime(session.getEndTime())
                .qrToken(session.getQrToken())
                .qrImageUrl("/api/attendance-sessions/" + session.getSessionId() + "/qr")
                .expiryTime(session.getExpiryTime())
                .status(session.getStatus())
                .build();
    }

    public AttendanceSession toEntity(AttendanceSessionRequest request) {
        if (request == null) return null;
        return AttendanceSession.builder()
                .sessionDate(request.getSessionDate())
                .startTime(request.getStartTime())
                .endTime(request.getEndTime())
                .qrToken(request.getQrToken())
                .expiryTime(request.getExpiryTime())
                .status(request.getStatus())
                .build();
    }

    public void updateEntity(AttendanceSessionRequest request, AttendanceSession session) {
        if (request == null || session == null) return;
        session.setSessionDate(request.getSessionDate());
        session.setStartTime(request.getStartTime());
        session.setEndTime(request.getEndTime());
        session.setQrToken(request.getQrToken());
        session.setExpiryTime(request.getExpiryTime());
        session.setStatus(request.getStatus());
    }
}
