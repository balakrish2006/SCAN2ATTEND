package com.scan2attend.service.impl;

import com.scan2attend.dto.request.MarkAttendanceRequest;
import com.scan2attend.dto.request.ManualAttendanceRequest;
import com.scan2attend.dto.response.AttendanceResponse;
import com.scan2attend.dto.response.AttendanceSummaryResponse;
import com.scan2attend.entity.*;
import com.scan2attend.enums.SessionStatus;
import com.scan2attend.enums.EnrollmentStatus;
import com.scan2attend.enums.AttendanceStatus;
import com.scan2attend.exception.BadRequestException;
import com.scan2attend.exception.ResourceNotFoundException;
import com.scan2attend.mapper.AttendanceMapper;
import com.scan2attend.repository.*;
import com.scan2attend.service.AttendanceService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;
import java.util.Optional;
import java.util.Set;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
@Transactional(readOnly = true)
public class AttendanceServiceImpl implements AttendanceService {

    private final AttendanceRecordRepository recordRepository;
    private final AttendanceSessionRepository sessionRepository;
    private final StudentRepository studentRepository;
    private final FacultyRepository facultyRepository;
    private final UserRepository userRepository;
    private final StudentSemesterEnrollmentRepository enrollmentRepository;
    private final AttendanceMapper attendanceMapper;

    @Override
    @Transactional
    public AttendanceResponse markAttendance(MarkAttendanceRequest request) {
        String email = SecurityContextHolder.getContext().getAuthentication().getName();
        log.info("Student {} attempting to mark attendance by QR", email);

        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));
        Student student = studentRepository.findByUserUserId(user.getUserId())
                .orElseThrow(() -> new ResourceNotFoundException("Student profile not found"));

        if (Boolean.FALSE.equals(user.getStatus())) {
            log.warn("Mark attendance failed: Student account {} is inactive", email);
            throw new BadRequestException("Student account is inactive");
        }

        AttendanceSession session = sessionRepository.findByQrToken(request.getQrToken())
                .orElseThrow(() -> new BadRequestException("Invalid QR token"));

        if (session.getStatus() != SessionStatus.OPEN || session.getExpiryTime().isBefore(LocalDateTime.now())) {
            log.warn("Mark attendance failed: Session ID {} is closed or expired", session.getSessionId());
            throw new BadRequestException("Session is closed or expired");
        }

        if (recordRepository.existsByAttendanceSessionSessionIdAndStudentStudentId(session.getSessionId(), student.getStudentId())) {
            log.warn("Mark attendance failed: Student ID {} already marked in session ID {}", student.getStudentId(), session.getSessionId());
            throw new BadRequestException("Attendance already marked for this session");
        }

        SubjectAllocation allocation = session.getSubjectAllocation();
        boolean isEligible = enrollmentRepository.existsByStudentStudentIdAndSectionSectionIdAndSemesterSemesterIdAndAcademicYearAcademicYearIdAndEnrollmentStatus(
                student.getStudentId(),
                allocation.getSection().getSectionId(),
                allocation.getSubject().getSemester().getSemesterId(),
                allocation.getAcademicYear().getAcademicYearId(),
                EnrollmentStatus.ACTIVE
        );

        if (!isEligible) {
            log.warn("Mark attendance failed: Student ID {} is not enrolled in section ID {}", student.getStudentId(), allocation.getSection().getSectionId());
            throw new BadRequestException("You are not eligible/enrolled in this class section");
        }

        AttendanceRecord record = AttendanceRecord.builder()
                .attendanceSession(session)
                .student(student)
                .attendanceTime(LocalDateTime.now())
                .status(AttendanceStatus.PRESENT)
                .build();

        AttendanceRecord saved = recordRepository.save(record);
        log.info("Attendance marked successfully for student ID {} in session ID {}", student.getStudentId(), session.getSessionId());
        return attendanceMapper.toResponse(saved);
    }

    @Override
    public Page<AttendanceResponse> getMyAttendanceHistory(Pageable pageable) {
        String email = SecurityContextHolder.getContext().getAuthentication().getName();
        log.info("Fetching paginated history for student: {}", email);
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));
        Student student = studentRepository.findByUserUserId(user.getUserId())
                .orElseThrow(() -> new ResourceNotFoundException("Student profile not found"));

        return recordRepository.findByStudentStudentId(student.getStudentId(), pageable)
                .map(attendanceMapper::toResponse);
    }

    @Override
    public List<AttendanceResponse> getMyTodayAttendance() {
        String email = SecurityContextHolder.getContext().getAuthentication().getName();
        log.info("Fetching today's attendance for student: {}", email);
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));
        Student student = studentRepository.findByUserUserId(user.getUserId())
                .orElseThrow(() -> new ResourceNotFoundException("Student profile not found"));

        LocalDateTime start = LocalDate.now().atStartOfDay();
        LocalDateTime end = LocalDate.now().atTime(LocalTime.MAX);

        return recordRepository.findByStudentStudentIdAndAttendanceTimeBetween(student.getStudentId(), start, end).stream()
                .map(attendanceMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    public List<AttendanceResponse> getAttendanceBySession(Long sessionId) {
        log.info("Fetching all records for session: {}", sessionId);
        return recordRepository.findByAttendanceSessionSessionId(sessionId).stream()
                .map(attendanceMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    public AttendanceSummaryResponse getSessionSummary(Long sessionId) {
        log.info("Generating summary statistics for session: {}", sessionId);
        AttendanceSession session = sessionRepository.findById(sessionId)
                .orElseThrow(() -> new ResourceNotFoundException("Attendance session not found"));

        long present = recordRepository.countByAttendanceSessionSessionIdAndStatus(sessionId, AttendanceStatus.PRESENT);
        long excused = recordRepository.countByAttendanceSessionSessionIdAndStatus(sessionId, AttendanceStatus.EXCUSED);

        SubjectAllocation allocation = session.getSubjectAllocation();
        long total = enrollmentRepository.countBySectionSectionIdAndSemesterSemesterIdAndAcademicYearAcademicYearId(
                allocation.getSection().getSectionId(),
                allocation.getSubject().getSemester().getSemesterId(),
                allocation.getAcademicYear().getAcademicYearId()
        );

        long absent = total - (present + excused);
        if (absent < 0) absent = 0;

        double percentage = total > 0 ? ((double) (present + excused) / total) * 100.0 : 0.0;
        percentage = Math.round(percentage * 100.0) / 100.0;

        String status = session.getStatus().toString();
        if (session.getStatus() == SessionStatus.OPEN && session.getExpiryTime().isBefore(LocalDateTime.now())) {
            status = "EXPIRED";
        }

        return AttendanceSummaryResponse.builder()
                .totalStudents(total)
                .presentStudents(present)
                .absentStudents(absent)
                .excusedStudents(excused)
                .attendancePercentage(percentage)
                .sessionStatus(status)
                .build();
    }

    @Override
    public List<AttendanceResponse> getPresentStudents(Long sessionId) {
        log.info("Fetching present students for session: {}", sessionId);
        return recordRepository.findByAttendanceSessionSessionIdAndStatus(sessionId, AttendanceStatus.PRESENT).stream()
                .map(attendanceMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    public List<AttendanceResponse> getAbsentStudents(Long sessionId) {
        log.info("Fetching absent students for session: {}", sessionId);
        AttendanceSession session = sessionRepository.findById(sessionId)
                .orElseThrow(() -> new ResourceNotFoundException("Attendance session not found"));

        SubjectAllocation allocation = session.getSubjectAllocation();
        List<StudentSemesterEnrollment> enrollments = enrollmentRepository
                .findBySectionSectionIdAndSemesterSemesterIdAndAcademicYearAcademicYearIdAndEnrollmentStatus(
                        allocation.getSection().getSectionId(),
                        allocation.getSubject().getSemester().getSemesterId(),
                        allocation.getAcademicYear().getAcademicYearId(),
                        EnrollmentStatus.ACTIVE
                );

        Set<Long> attendedIds = recordRepository.findByAttendanceSessionSessionId(sessionId).stream()
                .map(r -> r.getStudent().getStudentId())
                .collect(Collectors.toSet());

        return enrollments.stream()
                .filter(e -> !attendedIds.contains(e.getStudent().getStudentId()))
                .map(e -> {
                    String name = e.getStudent().getUser().getFirstName() + " " +
                            (e.getStudent().getUser().getLastName() != null ? e.getStudent().getUser().getLastName() : "");
                    return AttendanceResponse.builder()
                            .sessionId(sessionId)
                            .studentId(e.getStudent().getStudentId())
                            .studentName(name.trim())
                            .registerNumber(e.getStudent().getRegisterNumber())
                            .courseName(e.getStudent().getCourse().getCourseName())
                            .sectionName(allocation.getSection().getSectionName())
                            .semesterName(allocation.getSubject().getSemester().getSemesterLabel())
                            .academicYearLabel(allocation.getAcademicYear().getLabel())
                            .subjectCode(allocation.getSubject().getSubjectCode())
                            .subjectName(allocation.getSubject().getSubjectName())
                            .status(AttendanceStatus.ABSENT)
                            .build();
                })
                .collect(Collectors.toList());
    }

    @Override
    public AttendanceResponse getStudentAttendanceInSession(Long sessionId, Long studentId) {
        log.info("Fetching attendance for student: {} in session: {}", studentId, sessionId);
        AttendanceSession session = sessionRepository.findById(sessionId)
                .orElseThrow(() -> new ResourceNotFoundException("Attendance session not found"));

        Optional<AttendanceRecord> record = recordRepository.findByAttendanceSessionSessionIdAndStudentStudentId(sessionId, studentId);
        if (record.isPresent()) {
            return attendanceMapper.toResponse(record.get());
        }

        SubjectAllocation allocation = session.getSubjectAllocation();
        boolean isEnrolled = enrollmentRepository.existsByStudentStudentIdAndSectionSectionIdAndSemesterSemesterIdAndAcademicYearAcademicYearIdAndEnrollmentStatus(
                studentId,
                allocation.getSection().getSectionId(),
                allocation.getSubject().getSemester().getSemesterId(),
                allocation.getAcademicYear().getAcademicYearId(),
                EnrollmentStatus.ACTIVE
        );

        if (!isEnrolled) {
            log.warn("Get student attendance failed: Student ID {} is not enrolled in this session's class", studentId);
            throw new BadRequestException("Student is not enrolled in this session's class");
        }

        Student student = studentRepository.findById(studentId)
                .orElseThrow(() -> new ResourceNotFoundException("Student not found"));

        String name = student.getUser().getFirstName() + " " +
                (student.getUser().getLastName() != null ? student.getUser().getLastName() : "");

        return AttendanceResponse.builder()
                .sessionId(sessionId)
                .studentId(studentId)
                .studentName(name.trim())
                .registerNumber(student.getRegisterNumber())
                .courseName(student.getCourse().getCourseName())
                .sectionName(allocation.getSection().getSectionName())
                            .semesterName(allocation.getSubject().getSemester().getSemesterLabel())
                .academicYearLabel(allocation.getAcademicYear().getLabel())
                .subjectCode(allocation.getSubject().getSubjectCode())
                .subjectName(allocation.getSubject().getSubjectName())
                .status(AttendanceStatus.ABSENT)
                .build();
    }

    @Override
    @Transactional
    public AttendanceResponse markManualAttendance(Long sessionId, ManualAttendanceRequest request) {
        String email = SecurityContextHolder.getContext().getAuthentication().getName();
        log.info("Faculty {} attempting manual attendance mark for student ID {}", email, request.getStudentId());

        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));
        Faculty faculty = facultyRepository.findByUserUserId(user.getUserId())
                .orElseThrow(() -> new ResourceNotFoundException("Faculty profile not found"));

        AttendanceSession session = sessionRepository.findById(sessionId)
                .orElseThrow(() -> new ResourceNotFoundException("Attendance session not found"));

        SubjectAllocation allocation = session.getSubjectAllocation();
        if (!allocation.getFaculty().getFacultyId().equals(faculty.getFacultyId())) {
            log.warn("Manual attendance failed: Faculty ID {} does not own session ID {}", faculty.getFacultyId(), sessionId);
            throw new BadRequestException("You are not authorized to mark attendance for this session");
        }

        if (session.getStatus() != SessionStatus.OPEN || session.getExpiryTime().isBefore(LocalDateTime.now())) {
            log.warn("Manual attendance failed: Session ID {} is closed or expired", sessionId);
            throw new BadRequestException("Session is closed or expired");
        }

        boolean isEnrolled = enrollmentRepository.existsByStudentStudentIdAndSectionSectionIdAndSemesterSemesterIdAndAcademicYearAcademicYearIdAndEnrollmentStatus(
                request.getStudentId(),
                allocation.getSection().getSectionId(),
                allocation.getSubject().getSemester().getSemesterId(),
                allocation.getAcademicYear().getAcademicYearId(),
                EnrollmentStatus.ACTIVE
        );

        if (!isEnrolled) {
            log.warn("Manual attendance failed: Student ID {} is not enrolled in section ID {}", request.getStudentId(), allocation.getSection().getSectionId());
            throw new BadRequestException("Student is not enrolled in this section/term");
        }

        Optional<AttendanceRecord> existing = recordRepository.findByAttendanceSessionSessionIdAndStudentStudentId(sessionId, request.getStudentId());

        AttendanceRecord record;
        if (existing.isPresent()) {
            record = existing.get();
            record.setStatus(request.getStatus());
            record.setAttendanceTime(LocalDateTime.now());
        } else {
            Student student = studentRepository.findById(request.getStudentId())
                    .orElseThrow(() -> new ResourceNotFoundException("Student not found"));
            record = AttendanceRecord.builder()
                    .attendanceSession(session)
                    .student(student)
                    .attendanceTime(LocalDateTime.now())
                    .status(request.getStatus())
                    .build();
        }

        AttendanceRecord saved = recordRepository.save(record);
        log.info("Manual attendance marked successfully for student ID {} in session ID {}", request.getStudentId(), sessionId);
        
        AttendanceResponse response = attendanceMapper.toResponse(saved);
        response.setRemark(request.getRemark());
        return response;
    }
}
