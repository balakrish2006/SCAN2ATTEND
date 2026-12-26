package com.scan2attend.controller;

import com.scan2attend.dto.request.*;
import com.scan2attend.dto.response.*;
import com.scan2attend.service.AuthService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.Valid;

@RestController
@RequestMapping("/api/auth")
@RequiredArgsConstructor
@Validated
public class AuthController {

    private final AuthService authService;

    @PostMapping("/login")
    public ResponseEntity<ApiResponse<LoginResponse>> login(@RequestBody @Valid LoginRequest request) {
        LoginResponse response = authService.login(request);
        return ResponseEntity.ok(
                ApiResponse.<LoginResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Login Successful")
                        .data(response)
                        .build()
        );
    }

    @PostMapping("/register/student")
    public ResponseEntity<ApiResponse<UserResponse>> registerStudent(@RequestBody @Valid StudentRegisterRequest request) {
        UserResponse response = authService.registerStudent(request.getUser(), request.getStudent());
        return ResponseEntity.status(HttpStatus.CREATED).body(
                ApiResponse.<UserResponse>builder()
                        .success(true)
                        .status(201)
                        .message("Student registered successfully")
                        .data(response)
                        .build()
        );
    }

    @PostMapping("/register/faculty")
    public ResponseEntity<ApiResponse<UserResponse>> registerFaculty(@RequestBody @Valid FacultyRegisterRequest request) {
        UserResponse response = authService.registerFaculty(request.getUser(), request.getFaculty());
        return ResponseEntity.status(HttpStatus.CREATED).body(
                ApiResponse.<UserResponse>builder()
                        .success(true)
                        .status(201)
                        .message("Faculty registered successfully")
                        .data(response)
                        .build()
        );
    }

    @PostMapping("/register/admin")
    public ResponseEntity<ApiResponse<UserResponse>> registerAdmin(@RequestBody @Valid AdminRegisterRequest request) {
        UserResponse response = authService.createAdmin(request.getUser(), request.getAdmin());
        return ResponseEntity.status(HttpStatus.CREATED).body(
                ApiResponse.<UserResponse>builder()
                        .success(true)
                        .status(201)
                        .message("Admin created successfully")
                        .data(response)
                        .build()
        );
    }

    @PutMapping("/change-password")
    public ResponseEntity<ApiResponse<Void>> changePassword(@RequestBody @Valid ChangePasswordRequest request) {
        authService.changePassword(request);
        return ResponseEntity.ok(
                ApiResponse.<Void>builder()
                        .success(true)
                        .status(200)
                        .message("Password changed successfully")
                        .build()
        );
    }

    @PostMapping("/logout")
    public ResponseEntity<ApiResponse<Void>> logout() {
        return ResponseEntity.ok(
                ApiResponse.<Void>builder()
                        .success(true)
                        .status(200)
                        .message("Logged out successfully.")
                        .build()
        );
    }
}
