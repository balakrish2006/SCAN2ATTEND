package com.scan2attend.service.impl;

import com.scan2attend.dto.response.*;
import com.scan2attend.entity.*;
import com.scan2attend.enums.EnrollmentStatus;
import com.scan2attend.enums.AttendanceStatus;
import com.scan2attend.exception.BadRequestException;
import com.scan2attend.exception.ResourceNotFoundException;
import com.scan2attend.repository.*;
import com.scan2attend.service.AttendanceReportService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.TextStyle;
import java.util.*;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
@Transactional(readOnly = true)
public class AttendanceReportServiceImpl implements AttendanceReportService {

    private final UserRepository userRepository;
    private final StudentRepository studentRepository;
    private final FacultyRepository facultyRepository;
    private final CourseRepository courseRepository;
    private final DepartmentRepository departmentRepository;
    private final AcademicYearRepository academicYearRepository;
    private final SectionRepository sectionRepository;
    private final SubjectRepository subjectRepository;
    private final SubjectAllocationRepository allocationRepository;
    private final AttendanceSessionRepository sessionRepository;
    private final AttendanceRecordRepository recordRepository;
    private final StudentSemesterEnrollmentRepository enrollmentRepository;

    // Helper checks to decouple ownership validations
    private Student getAuthenticatedStudent() {
        String email = SecurityContextHolder.getContext().getAuthentication().getName();
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));
        return studentRepository.findByUserUserId(user.getUserId())
                .orElseThrow(() -> new ResourceNotFoundException("Student profile not found"));
    }

    private Faculty getAuthenticatedFaculty() {
        String email = SecurityContextHolder.getContext().getAuthentication().getName();
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));
        return facultyRepository.findByUserUserId(user.getUserId())
                .orElseThrow(() -> new ResourceNotFoundException("Faculty profile not found"));
    }

    private void validateStudentAccess(Long studentId) {
        boolean isAdmin = SecurityContextHolder.getContext().getAuthentication().getAuthorities().stream()
                .anyMatch(a -> a.getAuthority().equals("ROLE_ADMIN"));
        if (!isAdmin) {
            Student student = getAuthenticatedStudent();
            if (!student.getStudentId().equals(studentId)) {
                throw new AccessDeniedException("You are not authorized to access this report");
            }
        }
    }

    private void validateFacultyAccess(Long facultyId) {
        boolean isAdmin = SecurityContextHolder.getContext().getAuthentication().getAuthorities().stream()
                .anyMatch(a -> a.getAuthority().equals("ROLE_ADMIN"));
        if (!isAdmin) {
            Faculty faculty = getAuthenticatedFaculty();
            if (!faculty.getFacultyId().equals(facultyId)) {
                throw new AccessDeniedException("You are not authorized to access this report");
            }
        }
    }

    private StudentSemesterEnrollment getActiveEnrollment(Long studentId) {
        return enrollmentRepository.findAll().stream()
                .filter(e -> e.getStudent().getStudentId().equals(studentId) && e.getEnrollmentStatus() == EnrollmentStatus.ACTIVE)
                .findFirst()
                .orElseThrow(() -> new ResourceNotFoundException("Active enrollment not found for student"));
    }

    // Calculations helper
    private double calculatePercentage(long presentCount, long excusedCount, long totalClasses) {
        if (totalClasses == 0) return 100.0;
        double pct = ((double) (presentCount + excusedCount) / totalClasses) * 100.0;
        return Math.round(pct * 100.0) / 100.0;
    }

    // 1. My Report endpoints (Student)
    @Override
    public StudentAttendanceReportResponse getMyStudentReport() {
        Student student = getAuthenticatedStudent();
        return getStudentAttendanceReport(student.getStudentId());
    }

    @Override
    public List<SubjectAttendanceReportResponse> getMyStudentSubjectReport() {
        Student student = getAuthenticatedStudent();
        return getStudentSubjectAttendance(student.getStudentId());
    }

    @Override
    public List<MonthlyAttendanceReportResponse> getMyStudentMonthlyReport() {
        Student student = getAuthenticatedStudent();
        return getStudentMonthlyAttendance(student.getStudentId());
    }

    // 2. My Report endpoint (Faculty)
    @Override
    public FacultyAttendanceReportResponse getMyFacultyReport() {
        Faculty faculty = getAuthenticatedFaculty();
        return getFacultyAttendanceReport(faculty.getFacultyId());
    }

    // 3. Generic endpoints (restricted)
    @Override
    public StudentAttendanceReportResponse getStudentAttendanceReport(Long studentId) {
        validateStudentAccess(studentId);
        Student student = studentRepository.findById(studentId)
                .orElseThrow(() -> new ResourceNotFoundException("Student not found"));

        StudentSemesterEnrollment enrollment = getActiveEnrollment(studentId);
        Long sectionId = enrollment.getSection().getSectionId();
        Long semesterId = enrollment.getSemester().getSemesterId();
        Long academicYearId = enrollment.getAcademicYear().getAcademicYearId();

        // Total sessions conducted for student's active class
        long totalSessions = sessionRepository.findAll().stream()
                .filter(s -> s.getSubjectAllocation().getSection().getSectionId().equals(sectionId)
                        && s.getSubjectAllocation().getSubject().getSemester().getSemesterId().equals(semesterId)
                        && s.getSubjectAllocation().getAcademicYear().getAcademicYearId().equals(academicYearId))
                .count();

        long present = recordRepository.countByStudentStudentIdAndStatus(studentId, AttendanceStatus.PRESENT);
        long excused = recordRepository.countByStudentStudentIdAndStatus(studentId, AttendanceStatus.EXCUSED);
        
        long absent = totalSessions - (present + excused);
        if (absent < 0) absent = 0;

        String name = student.getUser().getFirstName() + " " +
                (student.getUser().getLastName() != null ? student.getUser().getLastName() : "");

        return StudentAttendanceReportResponse.builder()
                .studentId(studentId)
                .studentName(name.trim())
                .registerNumber(student.getRegisterNumber())
                .course(student.getCourse().getCourseName())
                .department(student.getCourse().getDepartment().getDepartmentName())
                .semester(enrollment.getSemester().getSemesterLabel())
                .section(enrollment.getSection().getSectionName())
                .academicYear(enrollment.getAcademicYear().getLabel())
                .totalClasses(totalSessions)
                .presentClasses(present)
                .absentClasses(absent)
                .excusedClasses(excused)
                .attendancePercentage(calculatePercentage(present, excused, totalSessions))
                .build();
    }

    @Override
    public List<SubjectAttendanceReportResponse> getStudentSubjectAttendance(Long studentId) {
        validateStudentAccess(studentId);
        StudentSemesterEnrollment enrollment = getActiveEnrollment(studentId);
        Long sectionId = enrollment.getSection().getSectionId();
        Long semesterId = enrollment.getSemester().getSemesterId();
        Long academicYearId = enrollment.getAcademicYear().getAcademicYearId();

        List<SubjectAllocation> allocations = allocationRepository.findAll().stream()
                .filter(a -> a.getSection().getSectionId().equals(sectionId)
                        && a.getSubject().getSemester().getSemesterId().equals(semesterId)
                        && a.getAcademicYear().getAcademicYearId().equals(academicYearId))
                .collect(Collectors.toList());

        List<AttendanceRecord> records = recordRepository.findByStudentStudentId(studentId);

        return allocations.stream().map(a -> {
            long totalClasses = sessionRepository.findAll().stream()
                    .filter(s -> s.getSubjectAllocation().getAllocationId().equals(a.getAllocationId()))
                    .count();

            long present = records.stream()
                    .filter(r -> r.getAttendanceSession().getSubjectAllocation().getAllocationId().equals(a.getAllocationId())
                            && r.getStatus() == AttendanceStatus.PRESENT)
                    .count();

            long excused = records.stream()
                    .filter(r -> r.getAttendanceSession().getSubjectAllocation().getAllocationId().equals(a.getAllocationId())
                            && r.getStatus() == AttendanceStatus.EXCUSED)
                    .count();

            long absent = totalClasses - (present + excused);
            if (absent < 0) absent = 0;

            String facultyName = "";
            if (a.getFaculty() != null && a.getFaculty().getUser() != null) {
                facultyName = a.getFaculty().getUser().getFirstName() + " " +
                        (a.getFaculty().getUser().getLastName() != null ? a.getFaculty().getUser().getLastName() : "");
                facultyName = facultyName.trim();
            }

            return SubjectAttendanceReportResponse.builder()
                    .subjectId(a.getSubject().getSubjectId())
                    .subjectCode(a.getSubject().getSubjectCode())
                    .subjectName(a.getSubject().getSubjectName())
                    .facultyName(facultyName)
                    .totalClasses(totalClasses)
                    .presentClasses(present)
                    .absentClasses(absent)
                    .attendancePercentage(calculatePercentage(present, excused, totalClasses))
                    .build();
        }).collect(Collectors.toList());
    }

    @Override
    public List<MonthlyAttendanceReportResponse> getStudentMonthlyAttendance(Long studentId) {
        validateStudentAccess(studentId);
        StudentSemesterEnrollment enrollment = getActiveEnrollment(studentId);
        Long sectionId = enrollment.getSection().getSectionId();
        Long semesterId = enrollment.getSemester().getSemesterId();
        Long academicYearId = enrollment.getAcademicYear().getAcademicYearId();

        List<AttendanceSession> sessions = sessionRepository.findAll().stream()
                .filter(s -> s.getSubjectAllocation().getSection().getSectionId().equals(sectionId)
                        && s.getSubjectAllocation().getSubject().getSemester().getSemesterId().equals(semesterId)
                        && s.getSubjectAllocation().getAcademicYear().getAcademicYearId().equals(academicYearId))
                .collect(Collectors.toList());

        List<AttendanceRecord> records = recordRepository.findByStudentStudentId(studentId);

        // Group sessions by YearMonth key
        Map<String, List<AttendanceSession>> grouped = sessions.stream()
                .collect(Collectors.groupingBy(s -> {
                    LocalDate date = s.getSessionDate();
                    return date.getYear() + "-" + String.format("%02d", date.getMonthValue());
                }));

        return grouped.entrySet().stream().map(entry -> {
            String monthKey = entry.getKey();
            List<AttendanceSession> monthlySessions = entry.getValue();
            long totalClasses = monthlySessions.size();

            Set<Long> monthlySessionIds = monthlySessions.stream()
                    .map(AttendanceSession::getSessionId)
                    .collect(Collectors.toSet());

            long present = records.stream()
                    .filter(r -> r.getStatus() == AttendanceStatus.PRESENT
                            && monthlySessionIds.contains(r.getAttendanceSession().getSessionId()))
                    .count();

            long excused = records.stream()
                    .filter(r -> r.getStatus() == AttendanceStatus.EXCUSED
                            && monthlySessionIds.contains(r.getAttendanceSession().getSessionId()))
                    .count();

            long absent = totalClasses - (present + excused);
            if (absent < 0) absent = 0;

            // Generate label e.g., "August 2026"
            String[] parts = monthKey.split("-");
            int year = Integer.parseInt(parts[0]);
            int monthVal = Integer.parseInt(parts[1]);
            String monthLabel = LocalDate.of(year, monthVal, 1).getMonth().getDisplayName(TextStyle.FULL, Locale.ENGLISH) + " " + year;

            return MonthlyAttendanceReportResponse.builder()
                    .month(monthLabel)
                    .totalClasses(totalClasses)
                    .presentClasses(present)
                    .absentClasses(absent)
                    .attendancePercentage(calculatePercentage(present, excused, totalClasses))
                    .build();
        }).sorted(Comparator.comparing(MonthlyAttendanceReportResponse::getMonth)).collect(Collectors.toList());
    }

    @Override
    public FacultyAttendanceReportResponse getFacultyAttendanceReport(Long facultyId) {
        validateFacultyAccess(facultyId);
        Faculty faculty = facultyRepository.findById(facultyId)
                .orElseThrow(() -> new ResourceNotFoundException("Faculty not found"));

        List<SubjectAllocation> allocations = allocationRepository.findAll().stream()
                .filter(a -> a.getFaculty().getFacultyId().equals(facultyId))
                .collect(Collectors.toList());

        long totalSessions = sessionRepository.findAll().stream()
                .filter(s -> s.getSubjectAllocation().getFaculty().getFacultyId().equals(facultyId))
                .count();

        long totalSubjects = allocations.size();

        Set<Long> studentIds = allocations.stream().flatMap(a -> enrollmentRepository
                .findBySectionSectionIdAndSemesterSemesterIdAndAcademicYearAcademicYearIdAndEnrollmentStatus(
                        a.getSection().getSectionId(),
                        a.getSubject().getSemester().getSemesterId(),
                        a.getAcademicYear().getAcademicYearId(),
                        EnrollmentStatus.ACTIVE
                ).stream().map(e -> e.getStudent().getStudentId()))
                .collect(Collectors.toSet());

        long totalUniqueStudents = studentIds.size();

        long sumPresent = 0;
        long sumTotalEnrolled = 0;

        List<AttendanceSession> sessions = sessionRepository.findAll().stream()
                .filter(s -> s.getSubjectAllocation().getFaculty().getFacultyId().equals(facultyId))
                .collect(Collectors.toList());

        for (AttendanceSession s : sessions) {
            long present = recordRepository.countByAttendanceSessionSessionIdAndStatus(s.getSessionId(), AttendanceStatus.PRESENT)
                    + recordRepository.countByAttendanceSessionSessionIdAndStatus(s.getSessionId(), AttendanceStatus.EXCUSED);

            long totalEnrolled = enrollmentRepository.countBySectionSectionIdAndSemesterSemesterIdAndAcademicYearAcademicYearId(
                    s.getSubjectAllocation().getSection().getSectionId(),
                    s.getSubjectAllocation().getSubject().getSemester().getSemesterId(),
                    s.getSubjectAllocation().getAcademicYear().getAcademicYearId()
            );

            sumPresent += present;
            sumTotalEnrolled += totalEnrolled;
        }

        String name = faculty.getUser().getFirstName() + " " +
                (faculty.getUser().getLastName() != null ? faculty.getUser().getLastName() : "");

        return FacultyAttendanceReportResponse.builder()
                .facultyId(facultyId)
                .facultyName(name.trim())
                .totalSessions(totalSessions)
                .totalStudents(totalUniqueStudents)
                .averageAttendancePercentage(calculatePercentage(sumPresent, 0, sumTotalEnrolled))
                .totalSubjects(totalSubjects)
                .build();
    }

    @Override
    public SubjectAttendanceReportResponse getSubjectAttendanceReport(Long subjectId) {
        Subject subject = subjectRepository.findById(subjectId)
                .orElseThrow(() -> new ResourceNotFoundException("Subject not found"));

        List<SubjectAllocation> allocations = allocationRepository.findAll().stream()
                .filter(a -> a.getSubject().getSubjectId().equals(subjectId))
                .collect(Collectors.toList());

        long totalSessions = 0;
        long sumPresent = 0;
        long sumTotalEnrolled = 0;

        for (SubjectAllocation a : allocations) {
            List<AttendanceSession> sessions = sessionRepository.findAll().stream()
                    .filter(s -> s.getSubjectAllocation().getAllocationId().equals(a.getAllocationId()))
                    .collect(Collectors.toList());

            totalSessions += sessions.size();

            for (AttendanceSession s : sessions) {
                long present = recordRepository.countByAttendanceSessionSessionIdAndStatus(s.getSessionId(), AttendanceStatus.PRESENT)
                        + recordRepository.countByAttendanceSessionSessionIdAndStatus(s.getSessionId(), AttendanceStatus.EXCUSED);

                long totalEnrolled = enrollmentRepository.countBySectionSectionIdAndSemesterSemesterIdAndAcademicYearAcademicYearId(
                        s.getSubjectAllocation().getSection().getSectionId(),
                        s.getSubjectAllocation().getSubject().getSemester().getSemesterId(),
                        s.getSubjectAllocation().getAcademicYear().getAcademicYearId()
                );

                sumPresent += present;
                sumTotalEnrolled += totalEnrolled;
            }
        }

        long absent = sumTotalEnrolled - sumPresent;
        if (absent < 0) absent = 0;

        String facultyNames = allocations.stream()
                .filter(a -> a.getFaculty() != null && a.getFaculty().getUser() != null)
                .map(a -> a.getFaculty().getUser().getFirstName() + " " + (a.getFaculty().getUser().getLastName() != null ? a.getFaculty().getUser().getLastName() : ""))
                .map(String::trim)
                .distinct()
                .collect(Collectors.joining(", "));

        return SubjectAttendanceReportResponse.builder()
                .subjectId(subjectId)
                .subjectCode(subject.getSubjectCode())
                .subjectName(subject.getSubjectName())
                .facultyName(facultyNames)
                .totalClasses(totalSessions)
                .presentClasses(sumPresent)
                .absentClasses(absent)
                .attendancePercentage(calculatePercentage(sumPresent, 0, sumTotalEnrolled))
                .build();
    }

    @Override
    public SectionAttendanceReportResponse getSectionAttendanceReport(Long sectionId) {
        Section section = sectionRepository.findById(sectionId)
                .orElseThrow(() -> new ResourceNotFoundException("Section not found"));

        long totalStudents = enrollmentRepository.findAll().stream()
                .filter(e -> e.getSection().getSectionId().equals(sectionId) && e.getEnrollmentStatus() == EnrollmentStatus.ACTIVE)
                .map(e -> e.getStudent().getStudentId())
                .distinct()
                .count();

        List<AttendanceSession> sessions = sessionRepository.findAll().stream()
                .filter(s -> s.getSubjectAllocation().getSection().getSectionId().equals(sectionId))
                .collect(Collectors.toList());

        long totalSessions = sessions.size();
        long sumPresent = 0;
        long sumTotalEnrolled = 0;

        for (AttendanceSession s : sessions) {
            long present = recordRepository.countByAttendanceSessionSessionIdAndStatus(s.getSessionId(), AttendanceStatus.PRESENT)
                    + recordRepository.countByAttendanceSessionSessionIdAndStatus(s.getSessionId(), AttendanceStatus.EXCUSED);

            long totalEnrolled = enrollmentRepository.countBySectionSectionIdAndSemesterSemesterIdAndAcademicYearAcademicYearId(
                    s.getSubjectAllocation().getSection().getSectionId(),
                    s.getSubjectAllocation().getSubject().getSemester().getSemesterId(),
                    s.getSubjectAllocation().getAcademicYear().getAcademicYearId()
            );

            sumPresent += present;
            sumTotalEnrolled += totalEnrolled;
        }

        return SectionAttendanceReportResponse.builder()
                .sectionId(sectionId)
                .sectionName(section.getSectionName())
                .totalStudents(totalStudents)
                .totalSessions(totalSessions)
                .averageAttendancePercentage(calculatePercentage(sumPresent, 0, sumTotalEnrolled))
                .build();
    }

    @Override
    public CourseAttendanceReportResponse getCourseAttendanceReport(Long courseId) {
        Course course = courseRepository.findById(courseId)
                .orElseThrow(() -> new ResourceNotFoundException("Course not found"));

        long totalStudents = studentRepository.findAll().stream()
                .filter(s -> s.getCourse().getCourseId().equals(courseId))
                .count();

        List<AttendanceSession> sessions = sessionRepository.findAll().stream()
                .filter(s -> s.getSubjectAllocation().getSubject().getCourse().getCourseId().equals(courseId))
                .collect(Collectors.toList());

        long totalSessions = sessions.size();
        long sumPresent = 0;
        long sumTotalEnrolled = 0;

        for (AttendanceSession s : sessions) {
            long present = recordRepository.countByAttendanceSessionSessionIdAndStatus(s.getSessionId(), AttendanceStatus.PRESENT)
                    + recordRepository.countByAttendanceSessionSessionIdAndStatus(s.getSessionId(), AttendanceStatus.EXCUSED);

            long totalEnrolled = enrollmentRepository.countBySectionSectionIdAndSemesterSemesterIdAndAcademicYearAcademicYearId(
                    s.getSubjectAllocation().getSection().getSectionId(),
                    s.getSubjectAllocation().getSubject().getSemester().getSemesterId(),
                    s.getSubjectAllocation().getAcademicYear().getAcademicYearId()
            );

            sumPresent += present;
            sumTotalEnrolled += totalEnrolled;
        }

        return CourseAttendanceReportResponse.builder()
                .courseId(courseId)
                .courseName(course.getCourseName())
                .totalStudents(totalStudents)
                .totalSessions(totalSessions)
                .averageAttendancePercentage(calculatePercentage(sumPresent, 0, sumTotalEnrolled))
                .build();
    }

    @Override
    public DepartmentAttendanceReportResponse getDepartmentAttendanceReport(Long departmentId) {
        Department department = departmentRepository.findById(departmentId)
                .orElseThrow(() -> new ResourceNotFoundException("Department not found"));

        long totalCourses = courseRepository.findAll().stream()
                .filter(c -> c.getDepartment().getDepartmentId().equals(departmentId))
                .count();

        long totalStudents = studentRepository.findAll().stream()
                .filter(s -> s.getCourse().getDepartment().getDepartmentId().equals(departmentId))
                .count();

        long totalFaculty = facultyRepository.findAll().stream()
                .filter(f -> f.getDepartment().getDepartmentId().equals(departmentId))
                .count();

        List<AttendanceSession> sessions = sessionRepository.findAll().stream()
                .filter(s -> s.getSubjectAllocation().getSubject().getCourse().getDepartment().getDepartmentId().equals(departmentId))
                .collect(Collectors.toList());

        long sumPresent = 0;
        long sumTotalEnrolled = 0;

        for (AttendanceSession s : sessions) {
            long present = recordRepository.countByAttendanceSessionSessionIdAndStatus(s.getSessionId(), AttendanceStatus.PRESENT)
                    + recordRepository.countByAttendanceSessionSessionIdAndStatus(s.getSessionId(), AttendanceStatus.EXCUSED);

            long totalEnrolled = enrollmentRepository.countBySectionSectionIdAndSemesterSemesterIdAndAcademicYearAcademicYearId(
                    s.getSubjectAllocation().getSection().getSectionId(),
                    s.getSubjectAllocation().getSubject().getSemester().getSemesterId(),
                    s.getSubjectAllocation().getAcademicYear().getAcademicYearId()
            );

            sumPresent += present;
            sumTotalEnrolled += totalEnrolled;
        }

        return DepartmentAttendanceReportResponse.builder()
                .departmentId(departmentId)
                .departmentName(department.getDepartmentName())
                .totalCourses(totalCourses)
                .totalStudents(totalStudents)
                .totalFaculty(totalFaculty)
                .averageAttendancePercentage(calculatePercentage(sumPresent, 0, sumTotalEnrolled))
                .build();
    }

    @Override
    public AcademicYearAttendanceReportResponse getAcademicYearAttendanceReport(Long academicYearId) {
        AcademicYear academicYear = academicYearRepository.findById(academicYearId)
                .orElseThrow(() -> new ResourceNotFoundException("Academic Year not found"));

        long totalStudents = enrollmentRepository.findAll().stream()
                .filter(e -> e.getAcademicYear().getAcademicYearId().equals(academicYearId) && e.getEnrollmentStatus() == EnrollmentStatus.ACTIVE)
                .map(e -> e.getStudent().getStudentId())
                .distinct()
                .count();

        List<AttendanceSession> sessions = sessionRepository.findAll().stream()
                .filter(s -> s.getSubjectAllocation().getAcademicYear().getAcademicYearId().equals(academicYearId))
                .collect(Collectors.toList());

        long totalSessions = sessions.size();
        long sumPresent = 0;
        long sumTotalEnrolled = 0;

        for (AttendanceSession s : sessions) {
            long present = recordRepository.countByAttendanceSessionSessionIdAndStatus(s.getSessionId(), AttendanceStatus.PRESENT)
                    + recordRepository.countByAttendanceSessionSessionIdAndStatus(s.getSessionId(), AttendanceStatus.EXCUSED);

            long totalEnrolled = enrollmentRepository.countBySectionSectionIdAndSemesterSemesterIdAndAcademicYearAcademicYearId(
                    s.getSubjectAllocation().getSection().getSectionId(),
                    s.getSubjectAllocation().getSubject().getSemester().getSemesterId(),
                    s.getSubjectAllocation().getAcademicYear().getAcademicYearId()
            );

            sumPresent += present;
            sumTotalEnrolled += totalEnrolled;
        }

        return AcademicYearAttendanceReportResponse.builder()
                .academicYearId(academicYearId)
                .academicYearName(academicYear.getLabel())
                .totalSessions(totalSessions)
                .totalStudents(totalStudents)
                .averageAttendancePercentage(calculatePercentage(sumPresent, 0, sumTotalEnrolled))
                .build();
    }

    @Override
    public DateRangeAttendanceReportResponse getAttendanceReportByDateRange(LocalDate startDate, LocalDate endDate) {
        if (startDate.isAfter(endDate)) {
            log.warn("Date range validation failed: startDate {} is after endDate {}", startDate, endDate);
            throw new BadRequestException("Start date cannot be after end date.");
        }

        if (startDate.isAfter(LocalDate.now()) || endDate.isAfter(LocalDate.now())) {
            log.warn("Date range validation failed: Future dates are not permitted");
            throw new BadRequestException("Dates cannot be in the future.");
        }

        List<AttendanceSession> sessions = sessionRepository.findAll().stream()
                .filter(s -> !s.getSessionDate().isBefore(startDate) && !s.getSessionDate().isAfter(endDate))
                .collect(Collectors.toList());

        long totalSessions = sessions.size();
        
        Set<Long> studentIds = sessions.stream().flatMap(s -> enrollmentRepository
                .findBySectionSectionIdAndSemesterSemesterIdAndAcademicYearAcademicYearIdAndEnrollmentStatus(
                        s.getSubjectAllocation().getSection().getSectionId(),
                        s.getSubjectAllocation().getSubject().getSemester().getSemesterId(),
                        s.getSubjectAllocation().getAcademicYear().getAcademicYearId(),
                        EnrollmentStatus.ACTIVE
                ).stream().map(e -> e.getStudent().getStudentId()))
                .collect(Collectors.toSet());

        long totalStudents = studentIds.size();

        long sumPresent = 0;
        long sumTotalEnrolled = 0;

        for (AttendanceSession s : sessions) {
            long present = recordRepository.countByAttendanceSessionSessionIdAndStatus(s.getSessionId(), AttendanceStatus.PRESENT)
                    + recordRepository.countByAttendanceSessionSessionIdAndStatus(s.getSessionId(), AttendanceStatus.EXCUSED);

            long totalEnrolled = enrollmentRepository.countBySectionSectionIdAndSemesterSemesterIdAndAcademicYearAcademicYearId(
                    s.getSubjectAllocation().getSection().getSectionId(),
                    s.getSubjectAllocation().getSubject().getSemester().getSemesterId(),
                    s.getSubjectAllocation().getAcademicYear().getAcademicYearId()
            );

            sumPresent += present;
            sumTotalEnrolled += totalEnrolled;
        }

        return DateRangeAttendanceReportResponse.builder()
                .startDate(startDate)
                .endDate(endDate)
                .totalSessions(totalSessions)
                .totalStudents(totalStudents)
                .averageAttendancePercentage(calculatePercentage(sumPresent, 0, sumTotalEnrolled))
                .build();
    }
}
