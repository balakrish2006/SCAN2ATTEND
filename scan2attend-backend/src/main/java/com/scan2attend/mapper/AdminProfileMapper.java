package com.scan2attend.mapper;

import com.scan2attend.dto.request.AdminProfileRequest;
import com.scan2attend.dto.response.AdminProfileResponse;
import com.scan2attend.entity.AdminProfile;
import org.springframework.stereotype.Component;

@Component
public class AdminProfileMapper {

    public AdminProfileResponse toResponse(AdminProfile adminProfile) {
        if (adminProfile == null) return null;
        return AdminProfileResponse.builder()
                .adminId(adminProfile.getAdminId())
                .userId(adminProfile.getUser() != null ? adminProfile.getUser().getUserId() : null)
                .employeeId(adminProfile.getEmployeeId())
                .email(adminProfile.getUser() != null ? adminProfile.getUser().getEmail() : null)
                .firstName(adminProfile.getUser() != null ? adminProfile.getUser().getFirstName() : null)
                .lastName(adminProfile.getUser() != null ? adminProfile.getUser().getLastName() : null)
                .build();
    }

    public AdminProfile toEntity(AdminProfileRequest request) {
        if (request == null) return null;
        return AdminProfile.builder()
                .employeeId(request.getEmployeeId())
                .build();
    }

    public void updateEntity(AdminProfileRequest request, AdminProfile adminProfile) {
        if (request == null || adminProfile == null) return;
        adminProfile.setEmployeeId(request.getEmployeeId());
    }
}
