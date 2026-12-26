package com.scan2attend.service;

import com.scan2attend.dto.request.*;
import com.scan2attend.dto.response.*;

public interface AuthService {
    LoginResponse login(LoginRequest request);
    UserResponse registerStudent(UserRequest userRequest, StudentRequest studentRequest);
    UserResponse registerFaculty(UserRequest userRequest, FacultyRequest facultyRequest);
    UserResponse createAdmin(UserRequest userRequest, AdminProfileRequest adminRequest);
    void changePassword(Long userId, String oldPassword, String newPassword);
    void changePassword(ChangePasswordRequest request);
    void logout(String token);
}
