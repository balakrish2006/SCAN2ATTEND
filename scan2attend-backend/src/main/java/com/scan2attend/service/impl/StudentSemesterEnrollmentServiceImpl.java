package com.scan2attend.service.impl;

import com.scan2attend.dto.request.StudentSemesterEnrollmentRequest;
import com.scan2attend.dto.response.StudentSemesterEnrollmentResponse;
import com.scan2attend.entity.*;
import com.scan2attend.enums.EnrollmentStatus;
import com.scan2attend.exception.BadRequestException;
import com.scan2attend.exception.ResourceNotFoundException;
import com.scan2attend.mapper.StudentSemesterEnrollmentMapper;
import com.scan2attend.repository.*;
import com.scan2attend.service.StudentSemesterEnrollmentService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
@Transactional(readOnly = true)
public class StudentSemesterEnrollmentServiceImpl implements StudentSemesterEnrollmentService {

    private final StudentSemesterEnrollmentRepository enrollmentRepository;
    private final StudentRepository studentRepository;
    private final AcademicYearRepository academicYearRepository;
    private final SemesterRepository semesterRepository;
    private final SectionRepository sectionRepository;
    private final StudentSemesterEnrollmentMapper enrollmentMapper;

    @Override
    @Transactional
    public StudentSemesterEnrollmentResponse enrollStudent(StudentSemesterEnrollmentRequest request) {
        log.info("Enrolling student ID: {} for semester ID: {}", request.getStudentId(), request.getSemesterId());

        boolean exists = enrollmentRepository.findAll().stream()
                .anyMatch(e -> e.getStudent().getStudentId().equals(request.getStudentId())
                        && e.getAcademicYear().getAcademicYearId().equals(request.getAcademicYearId())
                        && e.getSemester().getSemesterId().equals(request.getSemesterId()));
        if (exists) {
            log.warn("Enrollment already exists for student ID: {} in academic year ID: {} and semester ID: {}",
                    request.getStudentId(), request.getAcademicYearId(), request.getSemesterId());
            throw new BadRequestException("Student is already enrolled in this term");
        }

        Student student = studentRepository.findById(request.getStudentId())
                .orElseThrow(() -> new ResourceNotFoundException("Student not found"));
        AcademicYear academicYear = academicYearRepository.findById(request.getAcademicYearId())
                .orElseThrow(() -> new ResourceNotFoundException("Academic year not found"));
        Semester semester = semesterRepository.findById(request.getSemesterId())
                .orElseThrow(() -> new ResourceNotFoundException("Semester not found"));
        Section section = sectionRepository.findById(request.getSectionId())
                .orElseThrow(() -> new ResourceNotFoundException("Section not found"));

        // Set any other ACTIVE enrollment for this student to COMPLETED/PROMOTED
        deactivateCurrentEnrollment(request.getStudentId());

        StudentSemesterEnrollment enrollment = enrollmentMapper.toEntity(request);
        enrollment.setStudent(student);
        enrollment.setAcademicYear(academicYear);
        enrollment.setSemester(semester);
        enrollment.setSection(section);
        enrollment.setEnrollmentStatus(EnrollmentStatus.ACTIVE);

        StudentSemesterEnrollment saved = enrollmentRepository.save(enrollment);
        log.info("Student enrolled successfully with ID: {}", saved.getEnrollmentId());
        return enrollmentMapper.toResponse(saved);
    }

    @Override
    @Transactional
    public StudentSemesterEnrollmentResponse promoteStudent(Long studentId, Long targetSemesterId, Long targetAcademicYearId) {
        log.info("Promoting student ID: {} to semester ID: {}", studentId, targetSemesterId);
        Student student = studentRepository.findById(studentId)
                .orElseThrow(() -> new ResourceNotFoundException("Student not found"));

        StudentSemesterEnrollment current = enrollmentRepository.findAll().stream()
                .filter(e -> e.getStudent().getStudentId().equals(studentId) && e.getEnrollmentStatus() == EnrollmentStatus.ACTIVE)
                .findFirst()
                .orElseThrow(() -> new BadRequestException("No active enrollment found to promote"));

        // Deactivate current enrollment
        current.setEnrollmentStatus(EnrollmentStatus.PROMOTED);
        enrollmentRepository.save(current);

        AcademicYear targetYear = academicYearRepository.findById(targetAcademicYearId)
                .orElseThrow(() -> new ResourceNotFoundException("Target Academic year not found"));
        Semester targetSemester = semesterRepository.findById(targetSemesterId)
                .orElseThrow(() -> new ResourceNotFoundException("Target Semester not found"));

        StudentSemesterEnrollment promotion = StudentSemesterEnrollment.builder()
                .student(student)
                .academicYear(targetYear)
                .semester(targetSemester)
                .section(current.getSection()) // Keep the section by default
                .enrollmentStatus(EnrollmentStatus.ACTIVE)
                .build();

        StudentSemesterEnrollment saved = enrollmentRepository.save(promotion);
        log.info("Student promoted successfully. New enrollment ID: {}", saved.getEnrollmentId());
        return enrollmentMapper.toResponse(saved);
    }

    @Override
    @Transactional
    public StudentSemesterEnrollmentResponse transferSection(Long studentId, Long targetSectionId) {
        log.info("Transferring student ID: {} to section ID: {}", studentId, targetSectionId);
        Section section = sectionRepository.findById(targetSectionId)
                .orElseThrow(() -> new ResourceNotFoundException("Target section not found"));

        StudentSemesterEnrollment current = enrollmentRepository.findAll().stream()
                .filter(e -> e.getStudent().getStudentId().equals(studentId) && e.getEnrollmentStatus() == EnrollmentStatus.ACTIVE)
                .findFirst()
                .orElseThrow(() -> new BadRequestException("No active enrollment found to transfer"));

        current.setSection(section);
        StudentSemesterEnrollment updated = enrollmentRepository.save(current);
        log.info("Student transferred successfully to section ID: {}", targetSectionId);
        return enrollmentMapper.toResponse(updated);
    }

    @Override
    public StudentSemesterEnrollmentResponse getCurrentEnrollment(Long studentId) {
        log.info("Fetching current active enrollment for student ID: {}", studentId);
        StudentSemesterEnrollment active = enrollmentRepository.findAll().stream()
                .filter(e -> e.getStudent().getStudentId().equals(studentId) && e.getEnrollmentStatus() == EnrollmentStatus.ACTIVE)
                .findFirst()
                .orElseThrow(() -> new ResourceNotFoundException("No active enrollment found for student"));
        return enrollmentMapper.toResponse(active);
    }

    @Override
    public List<StudentSemesterEnrollmentResponse> getEnrollmentHistory(Long studentId) {
        log.info("Fetching enrollment history for student ID: {}", studentId);
        return enrollmentRepository.findAll().stream()
                .filter(e -> e.getStudent().getStudentId().equals(studentId))
                .map(enrollmentMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    public StudentSemesterEnrollmentResponse getEnrollmentById(Long id) {
        log.info("Fetching enrollment by ID: {}", id);
        StudentSemesterEnrollment enrollment = enrollmentRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Enrollment record not found"));
        return enrollmentMapper.toResponse(enrollment);
    }

    @Override
    public List<StudentSemesterEnrollmentResponse> getAllEnrollments() {
        log.info("Fetching all enrollment records");
        return enrollmentRepository.findAll().stream()
                .map(enrollmentMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    @Transactional
    public StudentSemesterEnrollmentResponse updateEnrollmentStatus(Long id, EnrollmentStatus status) {
        log.info("Updating status of enrollment ID: {} to {}", id, status);
        StudentSemesterEnrollment enrollment = enrollmentRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Enrollment record not found"));
        enrollment.setEnrollmentStatus(status);
        StudentSemesterEnrollment updated = enrollmentRepository.save(enrollment);
        return enrollmentMapper.toResponse(updated);
    }

    @Override
    @Transactional
    public void deleteEnrollment(Long id) {
        log.info("Deleting enrollment record ID: {}", id);
        StudentSemesterEnrollment enrollment = enrollmentRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Enrollment record not found"));
        enrollmentRepository.delete(enrollment);
    }

    private void deactivateCurrentEnrollment(Long studentId) {
        enrollmentRepository.findAll().stream()
                .filter(e -> e.getStudent().getStudentId().equals(studentId) && e.getEnrollmentStatus() == EnrollmentStatus.ACTIVE)
                .forEach(e -> {
                    e.setEnrollmentStatus(EnrollmentStatus.COMPLETED);
                    enrollmentRepository.save(e);
                });
    }
}
