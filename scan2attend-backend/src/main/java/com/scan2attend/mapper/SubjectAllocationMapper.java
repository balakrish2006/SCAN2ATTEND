package com.scan2attend.mapper;

import com.scan2attend.dto.request.SubjectAllocationRequest;
import com.scan2attend.dto.response.SubjectAllocationResponse;
import com.scan2attend.entity.SubjectAllocation;
import org.springframework.stereotype.Component;

@Component
public class SubjectAllocationMapper {

    public SubjectAllocationResponse toResponse(SubjectAllocation allocation) {
        if (allocation == null) return null;
        String facultyName = "";
        if (allocation.getFaculty() != null && allocation.getFaculty().getUser() != null) {
            facultyName = allocation.getFaculty().getUser().getFirstName() + " " +
                    (allocation.getFaculty().getUser().getLastName() != null ? allocation.getFaculty().getUser().getLastName() : "");
            facultyName = facultyName.trim();
        }

        return SubjectAllocationResponse.builder()
                .allocationId(allocation.getAllocationId())
                .subjectId(allocation.getSubject() != null ? allocation.getSubject().getSubjectId() : null)
                .subjectCode(allocation.getSubject() != null ? allocation.getSubject().getSubjectCode() : null)
                .subjectName(allocation.getSubject() != null ? allocation.getSubject().getSubjectName() : null)
                .facultyId(allocation.getFaculty() != null ? allocation.getFaculty().getFacultyId() : null)
                .facultyName(facultyName)
                .academicYearId(allocation.getAcademicYear() != null ? allocation.getAcademicYear().getAcademicYearId() : null)
                .academicYearLabel(allocation.getAcademicYear() != null ? allocation.getAcademicYear().getLabel() : null)
                .sectionId(allocation.getSection() != null ? allocation.getSection().getSectionId() : null)
                .sectionName(allocation.getSection() != null ? allocation.getSection().getSectionName() : null)
                .build();
    }

    public SubjectAllocation toEntity(SubjectAllocationRequest request) {
        if (request == null) return null;
        return SubjectAllocation.builder().build();
    }
}
