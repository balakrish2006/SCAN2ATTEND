package com.scan2attend.service.impl;

import com.scan2attend.dto.request.AttendanceRecordRequest;
import com.scan2attend.dto.request.AttendanceScanRequest;
import com.scan2attend.dto.response.AttendanceRecordResponse;
import com.scan2attend.dto.response.AttendanceScanResponse;
import com.scan2attend.entity.*;
import com.scan2attend.enums.AttendanceStatus;
import com.scan2attend.enums.EnrollmentStatus;
import com.scan2attend.enums.SessionStatus;
import com.scan2attend.exception.BadRequestException;
import com.scan2attend.exception.ResourceNotFoundException;
import com.scan2attend.mapper.AttendanceRecordMapper;
import com.scan2attend.repository.*;
import com.scan2attend.service.AttendanceRecordService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
@Transactional(readOnly = true)
public class AttendanceRecordServiceImpl implements AttendanceRecordService {

    private final AttendanceRecordRepository recordRepository;
    private final AttendanceSessionRepository sessionRepository;
    private final StudentRepository studentRepository;
    private final StudentSemesterEnrollmentRepository enrollmentRepository;
    private final AttendanceRecordMapper recordMapper;

    @Override
    @Transactional
    public AttendanceScanResponse markAttendance(AttendanceScanRequest request) {
        log.info("Processing QR scan attendance for student ID: {}", request.getStudentId());

        AttendanceSession session = sessionRepository.findByQrToken(request.getQrToken())
                .orElseThrow(() -> new BadRequestException("Invalid QR Code"));

        if (session.getStatus() != SessionStatus.OPEN || session.getExpiryTime().isBefore(LocalDateTime.now())) {
            log.warn("Scan failed: QR Session is closed or expired.");
            throw new BadRequestException("QR Code has expired or the session is closed");
        }

        Student student = studentRepository.findById(request.getStudentId())
                .orElseThrow(() -> new ResourceNotFoundException("Student not found"));

        // Verify student is enrolled in the same section as the subject allocation
        StudentSemesterEnrollment enrollment = enrollmentRepository.findAll().stream()
                .filter(e -> e.getStudent().getStudentId().equals(request.getStudentId())
                        && e.getEnrollmentStatus() == EnrollmentStatus.ACTIVE)
                .findFirst()
                .orElseThrow(() -> new BadRequestException("Student has no active enrollment for the current term"));

        SubjectAllocation allocation = session.getSubjectAllocation();
        if (!enrollment.getSection().getSectionId().equals(allocation.getSection().getSectionId())) {
            log.warn("Scan failed: Student section ID {} does not match session section ID {}", 
                    enrollment.getSection().getSectionId(), allocation.getSection().getSectionId());
            throw new BadRequestException("Student is not enrolled in the section for this session");
        }

        if (hasStudentAlreadyMarked(session.getSessionId(), request.getStudentId())) {
            log.warn("Scan failed: Student ID {} already marked attendance for session {}", request.getStudentId(), session.getSessionId());
            throw new BadRequestException("Attendance has already been marked for this session");
        }

        AttendanceRecord record = AttendanceRecord.builder()
                .attendanceSession(session)
                .student(student)
                .attendanceTime(LocalDateTime.now())
                .status(AttendanceStatus.PRESENT)
                .build();

        recordRepository.save(record);
        log.info("Attendance marked successfully for Student ID {} in Session {}", request.getStudentId(), session.getSessionId());

        return AttendanceScanResponse.builder()
                .message("Attendance Marked Successfully")
                .status("Present")
                .build();
    }

    @Override
    public boolean hasStudentAlreadyMarked(Long sessionId, Long studentId) {
        return recordRepository.findAll().stream()
                .anyMatch(r -> r.getAttendanceSession().getSessionId().equals(sessionId)
                        && r.getStudent().getStudentId().equals(studentId));
    }

    @Override
    public List<AttendanceRecordResponse> getAttendanceHistory(Long studentId) {
        log.info("Fetching attendance history for student ID: {}", studentId);
        return recordRepository.findAll().stream()
                .filter(r -> r.getStudent().getStudentId().equals(studentId))
                .map(recordMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    public List<AttendanceRecordResponse> getAttendanceByStudent(Long studentId, Long subjectId) {
        log.info("Fetching subject ID {} attendance for student ID: {}", subjectId, studentId);
        return recordRepository.findAll().stream()
                .filter(r -> r.getStudent().getStudentId().equals(studentId)
                        && r.getAttendanceSession().getSubjectAllocation().getSubject().getSubjectId().equals(subjectId))
                .map(recordMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    public List<AttendanceRecordResponse> getAttendanceBySession(Long sessionId) {
        log.info("Fetching attendance for session ID: {}", sessionId);
        return recordRepository.findAll().stream()
                .filter(r -> r.getAttendanceSession().getSessionId().equals(sessionId))
                .map(recordMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    public double calculateAttendancePercentage(Long studentId, Long subjectId) {
        log.info("Calculating attendance percentage for student ID {} and subject ID {}", studentId, subjectId);
        
        List<AttendanceRecord> totalRecordsForSubject = recordRepository.findAll().stream()
                .filter(r -> r.getAttendanceSession().getSubjectAllocation().getSubject().getSubjectId().equals(subjectId))
                .collect(Collectors.toList());

        // Find the allocation for this subject to count total sessions conducted
        long totalSessions = totalRecordsForSubject.stream()
                .map(r -> r.getAttendanceSession().getSessionId())
                .distinct()
                .count();

        if (totalSessions == 0) {
            return 0.0;
        }

        long sessionsAttended = totalRecordsForSubject.stream()
                .filter(r -> r.getStudent().getStudentId().equals(studentId) && r.getStatus() == AttendanceStatus.PRESENT)
                .count();

        double percentage = ((double) sessionsAttended / totalSessions) * 100.0;
        return Math.round(percentage * 100.0) / 100.0; // Round to 2 decimal places
    }

    @Override
    @Transactional
    public AttendanceRecordResponse createRecord(AttendanceRecordRequest request) {
        log.info("Manually creating attendance record");
        AttendanceSession session = sessionRepository.findById(request.getSessionId())
                .orElseThrow(() -> new ResourceNotFoundException("Session not found"));
        Student student = studentRepository.findById(request.getStudentId())
                .orElseThrow(() -> new ResourceNotFoundException("Student not found"));

        if (hasStudentAlreadyMarked(request.getSessionId(), request.getStudentId())) {
            throw new BadRequestException("Attendance already exists for this session and student");
        }

        AttendanceRecord record = recordMapper.toEntity(request);
        record.setAttendanceSession(session);
        record.setStudent(student);

        AttendanceRecord saved = recordRepository.save(record);
        return recordMapper.toResponse(saved);
    }

    @Override
    public AttendanceRecordResponse getRecordById(Long id) {
        log.info("Fetching attendance record by ID: {}", id);
        AttendanceRecord record = recordRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Attendance record not found"));
        return recordMapper.toResponse(record);
    }

    @Override
    public List<AttendanceRecordResponse> getAllRecords() {
        log.info("Fetching all attendance records");
        return recordRepository.findAll().stream()
                .map(recordMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    @Transactional
    public AttendanceRecordResponse updateRecordStatus(Long id, AttendanceStatus status) {
        log.info("Updating attendance record ID: {} to status: {}", id, status);
        AttendanceRecord record = recordRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Attendance record not found"));
        record.setStatus(status);
        AttendanceRecord saved = recordRepository.save(record);
        return recordMapper.toResponse(saved);
    }

    @Override
    @Transactional
    public void deleteRecord(Long id) {
        log.info("Deleting attendance record ID: {}", id);
        AttendanceRecord record = recordRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Attendance record not found"));
        recordRepository.delete(record);
    }
}
