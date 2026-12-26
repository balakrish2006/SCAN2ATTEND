package com.scan2attend.repository;

import com.scan2attend.entity.StudentSemesterEnrollment;
import com.scan2attend.enums.EnrollmentStatus;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface StudentSemesterEnrollmentRepository extends JpaRepository<StudentSemesterEnrollment, Long> {
    long countBySectionSectionIdAndSemesterSemesterIdAndAcademicYearAcademicYearId(Long sectionId, Long semesterId, Long academicYearId);
    boolean existsByStudentStudentIdAndSectionSectionIdAndSemesterSemesterIdAndAcademicYearAcademicYearIdAndEnrollmentStatus(
            Long studentId, Long sectionId, Long semesterId, Long academicYearId, EnrollmentStatus status);
    List<StudentSemesterEnrollment> findBySectionSectionIdAndSemesterSemesterIdAndAcademicYearAcademicYearIdAndEnrollmentStatus(
            Long sectionId, Long semesterId, Long academicYearId, EnrollmentStatus status);
}
