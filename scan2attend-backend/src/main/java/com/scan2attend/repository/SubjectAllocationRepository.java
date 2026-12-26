package com.scan2attend.repository;

import com.scan2attend.entity.SubjectAllocation;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface SubjectAllocationRepository extends JpaRepository<SubjectAllocation, Long> {
    boolean existsByFacultyFacultyId(Long facultyId);
    boolean existsBySubjectSubjectIdAndAcademicYearAcademicYearIdAndSectionSectionId(Long subjectId, Long academicYearId, Long sectionId);
    java.util.Optional<SubjectAllocation> findBySubjectSubjectIdAndAcademicYearAcademicYearIdAndSectionSectionId(Long subjectId, Long academicYearId, Long sectionId);
    List<SubjectAllocation> findByFacultyFacultyId(Long facultyId);
    List<SubjectAllocation> findByFacultyFacultyIdAndAcademicYearIsCurrentTrue(Long facultyId);
    List<SubjectAllocation> findBySectionSectionId(Long sectionId);
    List<SubjectAllocation> findBySubjectSubjectId(Long subjectId);
    List<SubjectAllocation> findByAcademicYearAcademicYearId(Long academicYearId);
}
