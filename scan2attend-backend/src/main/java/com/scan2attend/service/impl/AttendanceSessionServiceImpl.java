package com.scan2attend.service.impl;

import com.scan2attend.dto.request.AttendanceSessionRequest;
import com.scan2attend.dto.response.AttendanceSessionResponse;
import com.scan2attend.dto.response.AttendanceSessionStatisticsResponse;
import com.scan2attend.dto.response.AttendanceCountResponse;
import com.scan2attend.entity.*;
import com.scan2attend.enums.SessionStatus;
import com.scan2attend.enums.AttendanceStatus;
import com.scan2attend.exception.BadRequestException;
import com.scan2attend.exception.ResourceNotFoundException;
import com.scan2attend.mapper.AttendanceSessionMapper;
import com.scan2attend.repository.*;
import com.scan2attend.service.AttendanceSessionService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
@Transactional(readOnly = true)
public class AttendanceSessionServiceImpl implements AttendanceSessionService {

    private final AttendanceSessionRepository sessionRepository;
    private final SubjectAllocationRepository allocationRepository;
    private final StudentSemesterEnrollmentRepository enrollmentRepository;
    private final AttendanceRecordRepository recordRepository;
    private final UserRepository userRepository;
    private final FacultyRepository facultyRepository;
    private final AttendanceSessionMapper sessionMapper;

    @Override
    @Transactional
    public AttendanceSessionResponse createAttendanceSession(AttendanceSessionRequest request) {
        log.info("Creating attendance session for allocation ID: {}", request.getAllocationId());

        if (request.getEndTime().isBefore(request.getStartTime())) {
            log.warn("Invalid session times: End time must be after start time");
            throw new BadRequestException("End time must be after start time");
        }

        SubjectAllocation allocation = allocationRepository.findById(request.getAllocationId())
                .orElseThrow(() -> new ResourceNotFoundException("Subject allocation not found"));

        Long facultyId = allocation.getFaculty().getFacultyId();

        // Enforce Faculty session creation authorization check
        String email = org.springframework.security.core.context.SecurityContextHolder.getContext().getAuthentication().getName();
        User currentUser = userRepository.findByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));

        if (com.scan2attend.enums.Role.FACULTY.equals(currentUser.getRole())) {
            Faculty currentFaculty = facultyRepository.findByUserUserId(currentUser.getUserId())
                    .orElseThrow(() -> new ResourceNotFoundException("Faculty profile not found for user"));
            if (!facultyId.equals(currentFaculty.getFacultyId())) {
                log.warn("Unauthorized session create attempt by Faculty ID {} for Allocation Faculty ID {}", currentFaculty.getFacultyId(), facultyId);
                throw new BadRequestException("You are not authorized to start a session for another faculty's subject allocation.");
            }
        }

        // Enforce rule: Only one active session per faculty
        boolean activeExists = sessionRepository.findBySubjectAllocationFacultyFacultyIdAndStatusAndExpiryTimeAfter(
                facultyId, SessionStatus.OPEN, LocalDateTime.now()).isPresent();
        if (activeExists) {
            log.warn("Create session failed: Faculty ID {} already has an active session", facultyId);
            throw new BadRequestException("You already have an active attendance session running");
        }

        // Close any old open sessions for this allocation
        closeAllActiveSessionsForAllocation(request.getAllocationId());

        AttendanceSession session = sessionMapper.toEntity(request);
        session.setSubjectAllocation(allocation);
        
        // Securely generate UUID QR token and expiry time on the backend
        session.setQrToken(UUID.randomUUID().toString() + "-" + request.getAllocationId());
        
        // Expiry defaults to the end time of the session
        LocalDateTime expiry = LocalDateTime.of(request.getSessionDate(), request.getEndTime());
        session.setExpiryTime(expiry);
        session.setStatus(SessionStatus.OPEN);

        AttendanceSession saved = sessionRepository.save(session);
        log.info("Attendance session created successfully with ID: {}", saved.getSessionId());
        return sessionMapper.toResponse(saved);
    }

    @Override
    @Transactional
    public AttendanceSessionResponse closeAttendanceSession(Long sessionId) {
        log.info("Closing attendance session ID: {}", sessionId);
        AttendanceSession session = sessionRepository.findById(sessionId)
                .orElseThrow(() -> new ResourceNotFoundException("Attendance session not found"));

        session.setStatus(SessionStatus.CLOSED);
        AttendanceSession saved = sessionRepository.save(session);
        log.info("Attendance session ID: {} closed successfully", sessionId);
        return sessionMapper.toResponse(saved);
    }

    @Override
    public AttendanceSessionResponse getAttendanceSessionById(Long sessionId) {
        log.info("Fetching session by ID: {}", sessionId);
        AttendanceSession session = sessionRepository.findById(sessionId)
                .orElseThrow(() -> new ResourceNotFoundException("Attendance session not found"));
        
        // Auto-close if expired
        if (session.getStatus() == SessionStatus.OPEN && session.getExpiryTime().isBefore(LocalDateTime.now())) {
            session.setStatus(SessionStatus.CLOSED);
        }
        
        return sessionMapper.toResponse(session);
    }

    @Override
    public List<AttendanceSessionResponse> getMyAttendanceSessions() {
        String email = org.springframework.security.core.context.SecurityContextHolder.getContext().getAuthentication().getName();
        log.info("Fetching sessions for faculty email: {}", email);
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));
        Faculty faculty = facultyRepository.findByUserUserId(user.getUserId())
                .orElseThrow(() -> new ResourceNotFoundException("Faculty profile not found"));

        return sessionRepository.findBySubjectAllocationFacultyFacultyId(faculty.getFacultyId()).stream()
                .map(sessionMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    public List<AttendanceSessionResponse> getMyTodaySessions() {
        String email = org.springframework.security.core.context.SecurityContextHolder.getContext().getAuthentication().getName();
        log.info("Fetching today's sessions for faculty email: {}", email);
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));
        Faculty faculty = facultyRepository.findByUserUserId(user.getUserId())
                .orElseThrow(() -> new ResourceNotFoundException("Faculty profile not found"));

        return sessionRepository.findBySubjectAllocationFacultyFacultyIdAndSessionDate(faculty.getFacultyId(), LocalDate.now()).stream()
                .map(sessionMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    public AttendanceSessionStatisticsResponse getMySessionStatistics() {
        String email = org.springframework.security.core.context.SecurityContextHolder.getContext().getAuthentication().getName();
        log.info("Fetching session stats for faculty email: {}", email);
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));
        Faculty faculty = facultyRepository.findByUserUserId(user.getUserId())
                .orElseThrow(() -> new ResourceNotFoundException("Faculty profile not found"));

        List<AttendanceSession> sessions = sessionRepository.findBySubjectAllocationFacultyFacultyId(faculty.getFacultyId());
        
        long total = sessions.size();
        long active = sessions.stream().filter(s -> s.getStatus() == SessionStatus.OPEN && s.getExpiryTime().isAfter(LocalDateTime.now())).count();
        long closed = total - active;
        long today = sessions.stream().filter(s -> s.getSessionDate().equals(LocalDate.now())).count();

        return AttendanceSessionStatisticsResponse.builder()
                .totalSessions(total)
                .activeSessions(active)
                .closedSessions(closed)
                .todaySessions(today)
                .build();
    }

    @Override
    public AttendanceSessionResponse getMyActiveSession() {
        String email = org.springframework.security.core.context.SecurityContextHolder.getContext().getAuthentication().getName();
        log.info("Fetching active session for faculty email: {}", email);
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));
        Faculty faculty = facultyRepository.findByUserUserId(user.getUserId())
                .orElseThrow(() -> new ResourceNotFoundException("Faculty profile not found"));

        AttendanceSession active = sessionRepository.findBySubjectAllocationFacultyFacultyIdAndStatusAndExpiryTimeAfter(
                faculty.getFacultyId(), SessionStatus.OPEN, LocalDateTime.now())
                .orElseThrow(() -> new ResourceNotFoundException("No active session found"));

        return sessionMapper.toResponse(active);
    }

    @Override
    public String getSessionStatus(Long sessionId) {
        log.info("Fetching lightweight status check for session: {}", sessionId);
        AttendanceSession session = sessionRepository.findById(sessionId)
                .orElseThrow(() -> new ResourceNotFoundException("Attendance session not found"));

        if (session.getStatus() == SessionStatus.CLOSED || session.getExpiryTime().isBefore(LocalDateTime.now())) {
            return "CLOSED";
        }
        return "OPEN";
    }

    @Override
    public AttendanceCountResponse getAttendanceCount(Long sessionId) {
        log.info("Fetching live counts for session: {}", sessionId);
        AttendanceSession session = sessionRepository.findById(sessionId)
                .orElseThrow(() -> new ResourceNotFoundException("Attendance session not found"));

        long presentCount = recordRepository.countByAttendanceSessionSessionIdAndStatus(sessionId, AttendanceStatus.PRESENT);

        SubjectAllocation allocation = session.getSubjectAllocation();
        long totalCount = enrollmentRepository.countBySectionSectionIdAndSemesterSemesterIdAndAcademicYearAcademicYearId(
                allocation.getSection().getSectionId(),
                allocation.getSubject().getSemester().getSemesterId(),
                allocation.getAcademicYear().getAcademicYearId()
        );

        return AttendanceCountResponse.builder()
                .present(presentCount)
                .total(totalCount)
                .build();
    }

    @Override
    public byte[] generateQrCodeImage(Long sessionId) throws Exception {
        log.info("Generating local QR code image for session ID: {}", sessionId);
        AttendanceSession session = sessionRepository.findById(sessionId)
                .orElseThrow(() -> new ResourceNotFoundException("Attendance session not found"));

        if (session.getStatus() == SessionStatus.CLOSED || session.getExpiryTime().isBefore(LocalDateTime.now())) {
            log.warn("Cannot generate QR code: Session ID: {} is closed or expired", sessionId);
            throw new BadRequestException("Session is closed or expired");
        }

        com.google.zxing.qrcode.QRCodeWriter qrCodeWriter = new com.google.zxing.qrcode.QRCodeWriter();
        com.google.zxing.common.BitMatrix bitMatrix = qrCodeWriter.encode(session.getQrToken(), com.google.zxing.BarcodeFormat.QR_CODE, 300, 300);
        
        java.io.ByteArrayOutputStream pngOutputStream = new java.io.ByteArrayOutputStream();
        com.google.zxing.client.j2se.MatrixToImageWriter.writeToStream(bitMatrix, "PNG", pngOutputStream);
        return pngOutputStream.toByteArray();
    }

    @Override
    public List<AttendanceSessionResponse> getAttendanceSessionsByFaculty(Long facultyId) {
        log.info("Fetching sessions by faculty ID: {}", facultyId);
        return sessionRepository.findBySubjectAllocationFacultyFacultyId(facultyId).stream()
                .map(sessionMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    public List<AttendanceSessionResponse> getSessionsByAllocation(Long allocationId) {
        log.info("Fetching sessions for allocation ID: {}", allocationId);
        return sessionRepository.findBySubjectAllocationAllocationId(allocationId).stream()
                .map(sessionMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    public List<AttendanceSessionResponse> getSessionsByAcademicYear(Long academicYearId) {
        log.info("Fetching sessions for academic year ID: {}", academicYearId);
        return sessionRepository.findBySubjectAllocationAcademicYearAcademicYearId(academicYearId).stream()
                .map(sessionMapper::toResponse)
                .collect(Collectors.toList());
    }

    private void closeAllActiveSessionsForAllocation(Long allocationId) {
        sessionRepository.findBySubjectAllocationAllocationId(allocationId).stream()
                .filter(s -> s.getStatus() == SessionStatus.OPEN)
                .forEach(s -> {
                    s.setStatus(SessionStatus.CLOSED);
                    sessionRepository.save(s);
                });
    }
}
