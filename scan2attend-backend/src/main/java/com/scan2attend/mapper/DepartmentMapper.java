package com.scan2attend.mapper;

import com.scan2attend.dto.request.DepartmentRequest;
import com.scan2attend.dto.response.DepartmentResponse;
import com.scan2attend.entity.Department;
import org.springframework.stereotype.Component;

@Component
public class DepartmentMapper {

    public DepartmentResponse toResponse(Department department) {
        if (department == null) return null;
        return DepartmentResponse.builder()
                .departmentId(department.getDepartmentId())
                .departmentName(department.getDepartmentName())
                .departmentCode(department.getDepartmentCode())
                .build();
    }

    public Department toEntity(DepartmentRequest request) {
        if (request == null) return null;
        return Department.builder()
                .departmentName(request.getDepartmentName())
                .departmentCode(request.getDepartmentCode())
                .build();
    }

    public void updateEntity(DepartmentRequest request, Department department) {
        if (request == null || department == null) return;
        department.setDepartmentName(request.getDepartmentName());
        department.setDepartmentCode(request.getDepartmentCode());
    }
}
