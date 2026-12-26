package com.scan2attend.service.impl;

import com.scan2attend.dto.response.*;
import com.scan2attend.entity.*;
import com.scan2attend.enums.EnrollmentStatus;
import com.scan2attend.enums.SessionStatus;
import com.scan2attend.enums.AttendanceStatus;
import com.scan2attend.enums.NotificationType;
import com.scan2attend.exception.ResourceNotFoundException;
import com.scan2attend.mapper.AttendanceSessionMapper;
import com.scan2attend.repository.*;
import com.scan2attend.service.FacultyDashboardService;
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
public class FacultyDashboardServiceImpl implements FacultyDashboardService {

    private final UserRepository userRepository;
    private final FacultyRepository facultyRepository;
    private final SubjectAllocationRepository allocationRepository;
    private final AttendanceSessionRepository sessionRepository;
    private final AttendanceRecordRepository recordRepository;
    private final StudentSemesterEnrollmentRepository enrollmentRepository;
    
    private final AttendanceSessionMapper sessionMapper;

    private Faculty getAuthenticatedFaculty() {
        String email = SecurityContextHolder.getContext().getAuthentication().getName();
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));
        return facultyRepository.findByUserUserId(user.getUserId())
                .orElseThrow(() -> new ResourceNotFoundException("Faculty profile not found"));
    }

    private double calculatePercentage(long presentCount, long totalCount) {
        if (totalCount == 0) return 100.0;
        double pct = ((double) presentCount / totalCount) * 100.0;
        return Math.round(pct * 100.0) / 100.0;
    }

    @Override
    public FacultyDashboardResponse getDashboard() {
        log.info("Generating complete consolidated faculty dashboard information");
        
        FacultyProfileSummaryResponse profile = getProfile();
        FacultyStatisticsResponse statistics = getStatistics();
        FacultyTodayDashboardResponse today = getTodayDashboard();
        FacultyActiveSessionResponse activeSession = getActiveSessionSummary();
        List<FacultyUpcomingClassResponse> upcomingClasses = getUpcomingClasses();
        List<FacultySubjectDashboardResponse> subjects = getMySubjects();
        List<AttendanceSessionResponse> recentSessions = getRecentAttendanceSessions();
        List<FacultyNotificationResponse> notifications = getNotifications();

        // Generate Quick Actions based on active sessions
        boolean activeRunning = activeSession != null;
        List<FacultyQuickActionResponse> quickActions = Arrays.asList(
                FacultyQuickActionResponse.builder()
                        .title("Start Attendance")
                        .enabled(!activeRunning)
                        .icon("play")
                        .build(),
                FacultyQuickActionResponse.builder()
                        .title("Close Attendance")
                        .enabled(activeRunning)
                        .icon("stop")
                        .build(),
                FacultyQuickActionResponse.builder()
                        .title("View Reports")
                        .enabled(true)
                        .icon("report")
                        .build()
        );

        return FacultyDashboardResponse.builder()
                .profile(profile)
                .statistics(statistics)
                .today(today)
                .activeSession(activeSession)
                .upcomingClasses(upcomingClasses)
                .subjects(subjects)
                .recentAttendanceSessions(recentSessions)
                .notifications(notifications)
                .quickActions(quickActions)
                .build();
    }

    @Override
    public FacultyTodayDashboardResponse getTodayDashboard() {
        Faculty faculty = getAuthenticatedFaculty();
        List<AttendanceSession> sessions = sessionRepository.findBySubjectAllocationFacultyFacultyId(faculty.getFacultyId());

        List<AttendanceSession> todaySessions = sessions.stream()
                .filter(s -> s.getSessionDate().equals(LocalDate.now()))
                .collect(Collectors.toList());

        long totalClasses = todaySessions.size();
        
        long completedClasses = todaySessions.stream()
                .filter(s -> s.getStatus() == SessionStatus.CLOSED || s.getExpiryTime().isBefore(LocalDateTime.now()))
                .count();

        long remainingClasses = totalClasses - completedClasses;
        if (remainingClasses < 0) remainingClasses = 0;

        FacultyActiveSessionResponse activeSummary = getActiveSessionSummary();
        List<FacultyUpcomingClassResponse> upcoming = getUpcomingClasses();
        FacultyUpcomingClassResponse nextClass = upcoming.isEmpty() ? null : upcoming.get(0);

        // Standard response session mapper
        Optional<AttendanceSession> active = todaySessions.stream()
                .filter(s -> s.getStatus() == SessionStatus.OPEN && s.getExpiryTime().isAfter(LocalDateTime.now()))
                .findFirst();

        AttendanceSessionResponse activeResponse = active.map(sessionMapper::toResponse).orElse(null);

        return FacultyTodayDashboardResponse.builder()
                .totalClasses(totalClasses)
                .completedClasses(completedClasses)
                .remainingClasses(remainingClasses)
                .activeAttendanceSession(activeResponse)
                .nextClass(nextClass)
                .build();
    }

    @Override
    public FacultyActiveSessionResponse getActiveSessionSummary() {
        Faculty faculty = getAuthenticatedFaculty();
        Optional<AttendanceSession> activeOpt = sessionRepository.findBySubjectAllocationFacultyFacultyIdAndStatusAndExpiryTimeAfter(
                faculty.getFacultyId(), SessionStatus.OPEN, LocalDateTime.now());

        if (activeOpt.isEmpty()) {
            return null;
        }

        AttendanceSession s = activeOpt.get();
        SubjectAllocation allocation = s.getSubjectAllocation();

        long present = recordRepository.countByAttendanceSessionSessionIdAndStatus(s.getSessionId(), AttendanceStatus.PRESENT);
        long total = enrollmentRepository.countBySectionSectionIdAndSemesterSemesterIdAndAcademicYearAcademicYearId(
                allocation.getSection().getSectionId(),
                allocation.getSubject().getSemester().getSemesterId(),
                allocation.getAcademicYear().getAcademicYearId()
        );

        long remainingMinutes = Duration.between(LocalDateTime.now(), s.getExpiryTime()).toMinutes();

        return FacultyActiveSessionResponse.builder()
                .sessionId(s.getSessionId())
                .subjectCode(allocation.getSubject().getSubjectCode())
                .subjectName(allocation.getSubject().getSubjectName())
                .sectionName(allocation.getSection().getSectionName())
                .startedAt(s.getStartTime())
                .remainingMinutes(remainingMinutes < 0 ? 0 : remainingMinutes)
                .presentStudents(present)
                .totalStudents(total)
                .attendancePercentage(calculatePercentage(present, total))
                .build();
    }

    @Override
    public List<FacultySubjectDashboardResponse> getMySubjects() {
        Faculty faculty = getAuthenticatedFaculty();
        List<SubjectAllocation> allocations = allocationRepository.findByFacultyFacultyId(faculty.getFacultyId());

        return allocations.stream().map(a -> {
            List<AttendanceSession> sessions = sessionRepository.findBySubjectAllocationAllocationId(a.getAllocationId());
            long totalSessions = sessions.size();

            long sumPresentExcused = 0;
            long sumTotalEnrolled = 0;

            for (AttendanceSession s : sessions) {
                long presentExcused = recordRepository.countByAttendanceSessionSessionIdAndStatus(s.getSessionId(), AttendanceStatus.PRESENT)
                        + recordRepository.countByAttendanceSessionSessionIdAndStatus(s.getSessionId(), AttendanceStatus.EXCUSED);

                long totalEnrolled = enrollmentRepository.countBySectionSectionIdAndSemesterSemesterIdAndAcademicYearAcademicYearId(
                        s.getSubjectAllocation().getSection().getSectionId(),
                        s.getSubjectAllocation().getSubject().getSemester().getSemesterId(),
                        s.getSubjectAllocation().getAcademicYear().getAcademicYearId()
                );

                sumPresentExcused += presentExcused;
                sumTotalEnrolled += totalEnrolled;
            }

            return FacultySubjectDashboardResponse.builder()
                    .subjectId(a.getSubject().getSubjectId())
                    .subjectCode(a.getSubject().getSubjectCode())
                    .subjectName(a.getSubject().getSubjectName())
                    .sectionName(a.getSection().getSectionName())
                    .courseName(a.getSubject().getCourse().getCourseName())
                    .totalSessions(totalSessions)
                    .attendancePercentage(calculatePercentage(sumPresentExcused, sumTotalEnrolled))
                    .build();
        }).collect(Collectors.toList());
    }

    @Override
    public List<FacultyUpcomingClassResponse> getUpcomingClasses() {
        Faculty faculty = getAuthenticatedFaculty();
        List<AttendanceSession> sessions = sessionRepository.findBySubjectAllocationFacultyFacultyId(faculty.getFacultyId());

        List<AttendanceSession> upcoming = sessions.stream()
                .filter(s -> s.getSessionDate().equals(LocalDate.now()) && s.getStartTime().isAfter(LocalTime.now()))
                .sorted(Comparator.comparing(AttendanceSession::getStartTime))
                .collect(Collectors.toList());

        return upcoming.stream().map(s -> {
            SubjectAllocation allocation = s.getSubjectAllocation();
            String room = "Room " + (allocation.getSection().getSectionName().contains("A") ? "205" : "308");
            long remaining = Duration.between(LocalTime.now(), s.getStartTime()).toMinutes();

            return FacultyUpcomingClassResponse.builder()
                    .subjectCode(allocation.getSubject().getSubjectCode())
                    .subjectName(allocation.getSubject().getSubjectName())
                    .sectionName(allocation.getSection().getSectionName())
                    .startTime(s.getStartTime())
                    .room(room)
                    .remainingMinutes(remaining < 0 ? 0 : remaining)
                    .build();
        }).collect(Collectors.toList());
    }

    @Override
    public List<AttendanceSessionResponse> getRecentAttendanceSessions() {
        Faculty faculty = getAuthenticatedFaculty();
        return sessionRepository.findBySubjectAllocationFacultyFacultyId(faculty.getFacultyId()).stream()
                .sorted(Comparator.comparing(AttendanceSession::getSessionId).reversed())
                .limit(5)
                .map(sessionMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    public FacultyStatisticsResponse getStatistics() {
        Faculty faculty = getAuthenticatedFaculty();
        List<SubjectAllocation> allocations = allocationRepository.findByFacultyFacultyId(faculty.getFacultyId());
        long totalSubjects = allocations.size();

        List<AttendanceSession> sessions = sessionRepository.findBySubjectAllocationFacultyFacultyId(faculty.getFacultyId());
        long totalSessions = sessions.size();

        long openSessions = sessions.stream()
                .filter(s -> s.getStatus() == SessionStatus.OPEN && s.getExpiryTime().isAfter(LocalDateTime.now()))
                .count();

        long closedSessions = totalSessions - openSessions;
        long todaySessions = sessions.stream()
                .filter(s -> s.getSessionDate().equals(LocalDate.now()))
                .count();

        // Classes this week
        LocalDate today = LocalDate.now();
        LocalDate monday = today.minusDays(today.getDayOfWeek().getValue() - 1);
        LocalDate sunday = monday.plusDays(6);
        long classesThisWeek = sessions.stream()
                .filter(s -> !s.getSessionDate().isBefore(monday) && !s.getSessionDate().isAfter(sunday))
                .count();

        // Students present today
        long studentsPresentToday = 0;
        List<AttendanceSession> todaySessionsList = sessions.stream()
                .filter(s -> s.getSessionDate().equals(LocalDate.now()))
                .collect(Collectors.toList());
        for (AttendanceSession s : todaySessionsList) {
            studentsPresentToday += recordRepository.countByAttendanceSessionSessionIdAndStatus(s.getSessionId(), AttendanceStatus.PRESENT);
        }

        // Students covered
        Set<Long> studentIds = allocations.stream().flatMap(a -> enrollmentRepository
                .findBySectionSectionIdAndSemesterSemesterIdAndAcademicYearAcademicYearIdAndEnrollmentStatus(
                        a.getSection().getSectionId(),
                        a.getSubject().getSemester().getSemesterId(),
                        a.getAcademicYear().getAcademicYearId(),
                        EnrollmentStatus.ACTIVE
                ).stream().map(e -> e.getStudent().getStudentId()))
                .collect(Collectors.toSet());
        long totalStudentsCovered = studentIds.size();

        // Average attendance percentage
        long sumPresentExcused = 0;
        long sumTotalEnrolled = 0;
        for (AttendanceSession s : sessions) {
            long presentExcused = recordRepository.countByAttendanceSessionSessionIdAndStatus(s.getSessionId(), AttendanceStatus.PRESENT)
                    + recordRepository.countByAttendanceSessionSessionIdAndStatus(s.getSessionId(), AttendanceStatus.EXCUSED);

            long totalEnrolled = enrollmentRepository.countBySectionSectionIdAndSemesterSemesterIdAndAcademicYearAcademicYearId(
                    s.getSubjectAllocation().getSection().getSectionId(),
                    s.getSubjectAllocation().getSubject().getSemester().getSemesterId(),
                    s.getSubjectAllocation().getAcademicYear().getAcademicYearId()
            );

            sumPresentExcused += presentExcused;
            sumTotalEnrolled += totalEnrolled;
        }

        return FacultyStatisticsResponse.builder()
                .totalSubjects(totalSubjects)
                .totalSessions(totalSessions)
                .activeSessions(openSessions)
                .openSessions(openSessions)
                .closedSessions(closedSessions)
                .todaySessions(todaySessions)
                .classesThisWeek(classesThisWeek)
                .studentsPresentToday(studentsPresentToday)
                .totalStudentsCovered(totalStudentsCovered)
                .averageAttendancePercentage(calculatePercentage(sumPresentExcused, sumTotalEnrolled))
                .build();
    }

    @Override
    public FacultyProfileSummaryResponse getProfile() {
        Faculty faculty = getAuthenticatedFaculty();
        String name = faculty.getUser().getFirstName() + " " +
                (faculty.getUser().getLastName() != null ? faculty.getUser().getLastName() : "");

        return FacultyProfileSummaryResponse.builder()
                .facultyId(faculty.getFacultyId())
                .facultyName(name.trim())
                .employeeId(faculty.getEmployeeId())
                .designation(faculty.getDesignation())
                .departmentName(faculty.getDepartment().getDepartmentName())
                .email(faculty.getUser().getEmail())
                .phoneNumber(faculty.getUser().getPhoneNumber())
                .build();
    }

    @Override
    public List<FacultyNotificationResponse> getNotifications() {
        List<FacultyNotificationResponse> notifications = new ArrayList<>();
        FacultyActiveSessionResponse active = getActiveSessionSummary();

        if (active != null) {
            notifications.add(FacultyNotificationResponse.builder()
                    .id(UUID.randomUUID().toString())
                    .message("Session Active: Attendance is running for Section " + active.getSectionName() + ".")
                    .type(NotificationType.ALERT)
                    .timestamp(LocalDateTime.now())
                    .build());
        }

        List<FacultyUpcomingClassResponse> upcoming = getUpcomingClasses();
        if (!upcoming.isEmpty()) {
            FacultyUpcomingClassResponse next = upcoming.get(0);
            if (next.getRemainingMinutes() <= 15) {
                notifications.add(FacultyNotificationResponse.builder()
                        .id(UUID.randomUUID().toString())
                        .message("Class Alert: Your next session (" + next.getSubjectName() + ") starts in " + next.getRemainingMinutes() + " minutes.")
                        .type(NotificationType.WARNING)
                        .timestamp(LocalDateTime.now())
                        .build());
            }
        }

        List<FacultySubjectDashboardResponse> subjects = getMySubjects();
        for (FacultySubjectDashboardResponse s : subjects) {
            if (s.getAttendancePercentage() < 75.0 && s.getTotalSessions() > 0) {
                notifications.add(FacultyNotificationResponse.builder()
                        .id(UUID.randomUUID().toString())
                        .message("Performance Alert: Section " + s.getSectionName() + " has attendance below 75% in " + s.getSubjectName() + ".")
                        .type(NotificationType.WARNING)
                        .timestamp(LocalDateTime.now())
                        .build());
            }
        }

        if (notifications.isEmpty()) {
            notifications.add(FacultyNotificationResponse.builder()
                    .id(UUID.randomUUID().toString())
                    .message("All classes running smoothly. Have a great day!")
                    .type(NotificationType.INFO)
                    .timestamp(LocalDateTime.now())
                    .build());
        }

        return notifications;
    }
}
