package com.scan2attend.mapper;

import com.scan2attend.dto.request.FacultyRequest;
import com.scan2attend.dto.response.FacultyResponse;
import com.scan2attend.entity.Faculty;
import org.springframework.stereotype.Component;

@Component
public class FacultyMapper {

    public FacultyResponse toResponse(Faculty faculty) {
        if (faculty == null) return null;
        return FacultyResponse.builder()
                .facultyId(faculty.getFacultyId())
                .userId(faculty.getUser() != null ? faculty.getUser().getUserId() : null)
                .employeeId(faculty.getEmployeeId())
                .departmentId(faculty.getDepartment() != null ? faculty.getDepartment().getDepartmentId() : null)
                .departmentCode(faculty.getDepartment() != null ? faculty.getDepartment().getDepartmentCode() : null)
                .designation(faculty.getDesignation())
                .email(faculty.getUser() != null ? faculty.getUser().getEmail() : null)
                .firstName(faculty.getUser() != null ? faculty.getUser().getFirstName() : null)
                .lastName(faculty.getUser() != null ? faculty.getUser().getLastName() : null)
                .build();
    }

    public Faculty toEntity(FacultyRequest request) {
        if (request == null) return null;
        return Faculty.builder()
                .employeeId(request.getEmployeeId())
                .designation(request.getDesignation())
                .build();
    }

    public void updateEntity(FacultyRequest request, Faculty faculty) {
        if (request == null || faculty == null) return;
        faculty.setEmployeeId(request.getEmployeeId());
        faculty.setDesignation(request.getDesignation());
    }
}
