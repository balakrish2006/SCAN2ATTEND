package com.scan2attend.mapper;

import com.scan2attend.dto.request.UserRequest;
import com.scan2attend.dto.response.UserResponse;
import com.scan2attend.entity.User;
import org.springframework.stereotype.Component;

@Component
public class UserMapper {

    public UserResponse toResponse(User user) {
        if (user == null) return null;
        return UserResponse.builder()
                .userId(user.getUserId())
                .email(user.getEmail())
                .role(user.getRole())
                .firstName(user.getFirstName())
                .lastName(user.getLastName())
                .phoneNumber(user.getPhoneNumber())
                .profilePhotoUrl(user.getProfilePhotoUrl())
                .status(user.getStatus())
                .createdAt(user.getCreatedAt())
                .updatedAt(user.getUpdatedAt())
                .build();
    }

    public User toEntity(UserRequest request) {
        if (request == null) return null;
        return User.builder()
                .email(request.getEmail())
                .role(request.getRole())
                .firstName(request.getFirstName())
                .lastName(request.getLastName())
                .phoneNumber(request.getPhoneNumber())
                .profilePhotoUrl(request.getProfilePhotoUrl())
                .status(request.getStatus())
                .build();
    }

    public void updateEntity(UserRequest request, User user) {
        if (request == null || user == null) return;
        user.setEmail(request.getEmail());
        user.setRole(request.getRole());
        user.setFirstName(request.getFirstName());
        user.setLastName(request.getLastName());
        user.setPhoneNumber(request.getPhoneNumber());
        user.setProfilePhotoUrl(request.getProfilePhotoUrl());
        user.setStatus(request.getStatus());
    }
}
