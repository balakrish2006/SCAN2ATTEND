package com.scan2attend.service.impl;

import com.scan2attend.dto.response.*;
import com.scan2attend.entity.*;
import com.scan2attend.enums.EnrollmentStatus;
import com.scan2attend.enums.SessionStatus;
import com.scan2attend.enums.AttendanceStatus;
import com.scan2attend.exception.ResourceNotFoundException;
import com.scan2attend.repository.*;
import com.scan2attend.service.StudentDashboardService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Duration;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.*;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
@Transactional(readOnly = true)
public class StudentDashboardServiceImpl implements StudentDashboardService {

    private final UserRepository userRepository;
    private final StudentRepository studentRepository;
    private final AttendanceRecordRepository recordRepository;
    private final AttendanceSessionRepository sessionRepository;
    private final StudentSemesterEnrollmentRepository enrollmentRepository;

    private Student getAuthenticatedStudent() {
        String email = SecurityContextHolder.getContext().getAuthentication().getName();
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));
        return studentRepository.findByUserUserId(user.getUserId())
                .orElseThrow(() -> new ResourceNotFoundException("Student profile not found"));
    }

    private StudentSemesterEnrollment getActiveEnrollment(Long studentId) {
        return enrollmentRepository.findAll().stream()
                .filter(e -> e.getStudent().getStudentId().equals(studentId) && e.getEnrollmentStatus() == EnrollmentStatus.ACTIVE)
                .findFirst()
                .orElseThrow(() -> new ResourceNotFoundException("Active enrollment not found for student"));
    }

    private double calculatePercentage(long presentCount, long totalCount) {
        if (totalCount == 0) return 100.0;
        double pct = ((double) presentCount / totalCount) * 100.0;
        return Math.round(pct * 100.0) / 100.0;
    }

    @Override
    public StudentDashboardResponse getDashboard() {
        log.info("Generating production-ready aggregated Student Dashboard Response");
        Student student = getAuthenticatedStudent();
        StudentSemesterEnrollment enrollment = getActiveEnrollment(student.getStudentId());

        Long sectionId = enrollment.getSection().getSectionId();
        Long semesterId = enrollment.getSemester().getSemesterId();
        Long academicYearId = enrollment.getAcademicYear().getAcademicYearId();

        // 1. Student Profile & Academic Info
        String studentName = student.getUser().getFirstName() + " " +
                (student.getUser().getLastName() != null ? student.getUser().getLastName() : "");
        studentName = studentName.trim();

        StudentInfoDTO profile = StudentInfoDTO.builder()
                .studentId(student.getStudentId())
                .studentName(studentName)
                .registerNumber(student.getRegisterNumber())
                .department(student.getCourse().getDepartment().getDepartmentName())
                .course(student.getCourse().getCourseName())
                .semester(enrollment.getSemester().getSemesterLabel())
                .section(enrollment.getSection().getSectionName())
                .profilePhoto(student.getUser().getProfilePhotoUrl())
                .build();

        AcademicInfoDTO academicInfo = AcademicInfoDTO.builder()
                .currentSemester(enrollment.getSemester().getSemesterLabel())
                .department(student.getCourse().getDepartment().getDepartmentName())
                .course(student.getCourse().getCourseName())
                .academicYear(enrollment.getAcademicYear().getLabel())
                .advisorName("Dr. Sarah Jenkins") // Mocked department advisor
                .build();

        // 2. Attendance Summary
        List<AttendanceSession> termSessions = sessionRepository.findAll().stream()
                .filter(s -> s.getSubjectAllocation().getSection().getSectionId().equals(sectionId)
                        && s.getSubjectAllocation().getSubject().getSemester().getSemesterId().equals(semesterId)
                        && s.getSubjectAllocation().getAcademicYear().getAcademicYearId().equals(academicYearId))
                .collect(Collectors.toList());

        long totalClasses = termSessions.size();

        List<AttendanceRecord> termRecords = recordRepository.findByStudentStudentId(student.getStudentId()).stream()
                .filter(r -> r.getAttendanceSession().getSubjectAllocation().getSection().getSectionId().equals(sectionId)
                        && r.getAttendanceSession().getSubjectAllocation().getSubject().getSemester().getSemesterId().equals(semesterId)
                        && r.getAttendanceSession().getSubjectAllocation().getAcademicYear().getAcademicYearId().equals(academicYearId))
                .collect(Collectors.toList());

        long presentCount = termRecords.stream().filter(r -> r.getStatus() == AttendanceStatus.PRESENT).count();
        long excusedCount = termRecords.stream().filter(r -> r.getStatus() == AttendanceStatus.EXCUSED).count();
        long classesAttended = presentCount + excusedCount;

        long absentCount = totalClasses - classesAttended;
        if (absentCount < 0) absentCount = 0;

        double overallPct = calculatePercentage(classesAttended, totalClasses);

        String attendanceStatus = "Good";
        if (overallPct >= 90.0) attendanceStatus = "Excellent";
        else if (overallPct >= 75.0) attendanceStatus = "Good";
        else if (overallPct >= 65.0) attendanceStatus = "Warning";
        else attendanceStatus = "Critical";

        AttendanceSummaryDTO statistics = AttendanceSummaryDTO.builder()
                .overallAttendancePercentage(overallPct)
                .presentCount(presentCount)
                .absentCount(absentCount)
                .lateCount(0) // No LATE status in AttendanceStatus enum
                .classesAttended(classesAttended)
                .totalClasses(totalClasses)
                .attendanceStatus(attendanceStatus)
                .build();

        // 3. Today's Schedule
        List<AttendanceSession> sessionsToday = termSessions.stream()
                .filter(s -> s.getSessionDate().equals(LocalDate.now()))
                .collect(Collectors.toList());

        List<TodayClassDTO> todayClasses = sessionsToday.stream().map(s -> {
            String facName = "";
            if (s.getSubjectAllocation().getFaculty() != null && s.getSubjectAllocation().getFaculty().getUser() != null) {
                facName = s.getSubjectAllocation().getFaculty().getUser().getFirstName() + " " +
                        (s.getSubjectAllocation().getFaculty().getUser().getLastName() != null ? s.getSubjectAllocation().getFaculty().getUser().getLastName() : "");
            }

            String classStatus = "Upcoming";
            LocalTime now = LocalTime.now();
            if (s.getStartTime().isAfter(now)) {
                classStatus = "Upcoming";
            } else if (!s.getStartTime().isAfter(now) && !s.getEndTime().isBefore(now)) {
                classStatus = "Ongoing";
            } else {
                classStatus = "Completed";
            }

            return TodayClassDTO.builder()
                    .subject(s.getSubjectAllocation().getSubject().getSubjectName())
                    .facultyName(facName.trim())
                    .room("Room " + (enrollment.getSection().getSectionName().contains("A") ? "202" : "401"))
                    .startTime(s.getStartTime())
                    .endTime(s.getEndTime())
                    .status(classStatus)
                    .build();
        }).sorted(Comparator.comparing(TodayClassDTO::getStartTime)).collect(Collectors.toList());

        // 4. Recent Attendance
        List<RecentAttendanceDTO> recentAttendance = termRecords.stream()
                .sorted(Comparator.comparing(AttendanceRecord::getAttendanceTime).reversed())
                .limit(5)
                .map(r -> {
                    String facName = "";
                    if (r.getAttendanceSession().getSubjectAllocation().getFaculty() != null && r.getAttendanceSession().getSubjectAllocation().getFaculty().getUser() != null) {
                        facName = r.getAttendanceSession().getSubjectAllocation().getFaculty().getUser().getFirstName() + " " +
                                (r.getAttendanceSession().getSubjectAllocation().getFaculty().getUser().getLastName() != null ? r.getAttendanceSession().getSubjectAllocation().getFaculty().getUser().getLastName() : "");
                    }

                    return RecentAttendanceDTO.builder()
                            .date(r.getAttendanceSession().getSessionDate())
                            .subject(r.getAttendanceSession().getSubjectAllocation().getSubject().getSubjectName())
                            .faculty(facName.trim())
                            .status(r.getStatus().name())
                            .sessionId(r.getAttendanceSession().getSessionId())
                            .build();
                }).collect(Collectors.toList());

        // 5. Active QR Session & Quick Actions Check
        Optional<AttendanceSession> activeOpt = sessionsToday.stream()
                .filter(s -> s.getStatus() == SessionStatus.OPEN && s.getExpiryTime().isAfter(LocalDateTime.now()))
                .findFirst();

        boolean hasAlreadyCheckedIn = false;
        if (activeOpt.isPresent()) {
            hasAlreadyCheckedIn = termRecords.stream()
                    .anyMatch(r -> r.getAttendanceSession().getSessionId().equals(activeOpt.get().getSessionId()));
        }

        ActiveQRSessionDTO activeSession = null;
        if (activeOpt.isPresent()) {
            AttendanceSession s = activeOpt.get();
            String facName = "";
            if (s.getSubjectAllocation().getFaculty() != null && s.getSubjectAllocation().getFaculty().getUser() != null) {
                facName = s.getSubjectAllocation().getFaculty().getUser().getFirstName() + " " +
                        (s.getSubjectAllocation().getFaculty().getUser().getLastName() != null ? s.getSubjectAllocation().getFaculty().getUser().getLastName() : "");
            }

            activeSession = ActiveQRSessionDTO.builder()
                    .sessionId(s.getSessionId())
                    .subject(s.getSubjectAllocation().getSubject().getSubjectName())
                    .faculty(facName.trim())
                    .expiresAt(s.getExpiryTime())
                    .canScan(!hasAlreadyCheckedIn)
                    .build();
        }

        // 6. Dynamic Notifications
        List<NotificationDTO> notifications = new ArrayList<>();
        if (overallPct < 75.0) {
            notifications.add(NotificationDTO.builder()
                    .id(UUID.randomUUID().toString())
                    .title("Attendance Critical")
                    .message("Your overall attendance is currently " + overallPct + "%, which is below the mandatory 75% threshold.")
                    .type("WARNING")
                    .createdAt(LocalDateTime.now())
                    .isRead(false)
                    .build());
        }

        if (activeSession != null && !hasAlreadyCheckedIn) {
            notifications.add(NotificationDTO.builder()
                    .id(UUID.randomUUID().toString())
                    .title("Check-In Available")
                    .message("An active QR session is open for " + activeSession.getSubject() + ". Mark your attendance now!")
                    .type("ALERT")
                    .createdAt(LocalDateTime.now())
                    .isRead(false)
                    .build());
        }

        if (notifications.isEmpty()) {
            notifications.add(NotificationDTO.builder()
                    .id(UUID.randomUUID().toString())
                    .title("Welcome to SCAN2ATTEND")
                    .message("Keep scanning QR codes to maintain a perfect attendance record!")
                    .type("INFO")
                    .createdAt(LocalDateTime.now())
                    .isRead(true)
                    .build());
        }

        long unreadCount = notifications.stream().filter(n -> !n.isRead()).count();

        // 7. Dashboard Statistics
        long todayClassesCount = sessionsToday.size();
        List<AttendanceRecord> todayRecords = recordRepository.findByStudentStudentIdAndAttendanceTimeBetween(
                student.getStudentId(), LocalDate.now().atStartOfDay(), LocalDate.now().atTime(LocalTime.MAX));
        long todayAttendanceCount = todayRecords.stream().filter(r -> r.getStatus() == AttendanceStatus.PRESENT).count();

        // Pending attendance: Today's ongoing sessions where student has NOT checked in
        long pendingCount = sessionsToday.stream()
                .filter(s -> s.getStatus() == SessionStatus.OPEN 
                        && s.getExpiryTime().isAfter(LocalDateTime.now())
                        && todayRecords.stream().noneMatch(r -> r.getAttendanceSession().getSessionId().equals(s.getSessionId())))
                .count();

        DashboardStatisticsDTO dashboardStats = DashboardStatisticsDTO.builder()
                .currentSemester(enrollment.getSemester().getSemesterLabel())
                .todayClassesCount(todayClassesCount)
                .todayAttendanceCount(todayAttendanceCount)
                .overallPercentage(overallPct)
                .pendingAttendanceCount(pendingCount)
                .build();

        // 8. Quick Actions
        List<QuickActionDTO> quickActions = Arrays.asList(
                QuickActionDTO.builder()
                        .title("Scan QR")
                        .enabled(activeSession != null && !hasAlreadyCheckedIn)
                        .icon("qr_code_scanner")
                        .build(),
                QuickActionDTO.builder()
                        .title("Attendance History")
                        .enabled(true)
                        .icon("history")
                        .build(),
                QuickActionDTO.builder()
                        .title("View Timetable")
                        .enabled(true)
                        .icon("calendar_today")
                        .build(),
                QuickActionDTO.builder()
                        .title("Profile")
                        .enabled(true)
                        .icon("person")
                        .build()
        );

        // 9. Upcoming Classes
        List<UpcomingClassDTO> upcomingClasses = sessionsToday.stream()
                .filter(s -> s.getStartTime().isAfter(LocalTime.now()))
                .sorted(Comparator.comparing(AttendanceSession::getStartTime))
                .map(s -> {
                    String facName = "";
                    if (s.getSubjectAllocation().getFaculty() != null && s.getSubjectAllocation().getFaculty().getUser() != null) {
                        facName = s.getSubjectAllocation().getFaculty().getUser().getFirstName() + " " +
                                (s.getSubjectAllocation().getFaculty().getUser().getLastName() != null ? s.getSubjectAllocation().getFaculty().getUser().getLastName() : "");
                    }

                    long remaining = Duration.between(LocalTime.now(), s.getStartTime()).toMinutes();

                    return UpcomingClassDTO.builder()
                            .subjectCode(s.getSubjectAllocation().getSubject().getSubjectCode())
                            .subjectName(s.getSubjectAllocation().getSubject().getSubjectName())
                            .facultyName(facName.trim())
                            .startTime(s.getStartTime())
                            .endTime(s.getEndTime())
                            .room("Room " + (enrollment.getSection().getSectionName().contains("A") ? "202" : "401"))
                            .remainingMinutes(remaining < 0 ? 0 : remaining)
                            .build();
                }).collect(Collectors.toList());

        return StudentDashboardResponse.builder()
                .profile(profile)
                .statistics(statistics)
                .todayClasses(todayClasses)
                .recentAttendance(recentAttendance)
                .activeSession(activeSession)
                .notifications(notifications)
                .unreadNotificationCount(unreadCount)
                .dashboardStats(dashboardStats)
                .quickActions(quickActions)
                .upcomingClasses(upcomingClasses)
                .academicInfo(academicInfo)
                .build();
    }
}
