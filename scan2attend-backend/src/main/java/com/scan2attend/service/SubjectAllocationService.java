package com.scan2attend.service;

import com.scan2attend.dto.request.SubjectAllocationRequest;
import com.scan2attend.dto.response.SubjectAllocationResponse;

import java.util.List;

public interface SubjectAllocationService {
    SubjectAllocationResponse createSubjectAllocation(SubjectAllocationRequest request);
    SubjectAllocationResponse getSubjectAllocationById(Long id);
    List<SubjectAllocationResponse> getAllSubjectAllocations();
    SubjectAllocationResponse updateSubjectAllocation(Long id, SubjectAllocationRequest request);
    void deleteSubjectAllocation(Long id);

    List<SubjectAllocationResponse> getMyActiveAllocations();
    List<SubjectAllocationResponse> getAllocationsByFaculty(Long facultyId);
    List<SubjectAllocationResponse> getAllocationsBySection(Long sectionId);
    List<SubjectAllocationResponse> getAllocationsBySubject(Long subjectId);
    List<SubjectAllocationResponse> getAllocationsByAcademicYear(Long academicYearId);
}
