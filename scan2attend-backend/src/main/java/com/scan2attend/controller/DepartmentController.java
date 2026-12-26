package com.scan2attend.controller;

import com.scan2attend.dto.request.DepartmentRequest;
import com.scan2attend.dto.response.ApiResponse;
import com.scan2attend.dto.response.DepartmentResponse;
import com.scan2attend.service.DepartmentService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.Valid;
import java.util.List;

@RestController
@RequestMapping("/api/departments")
@RequiredArgsConstructor
@Validated
public class DepartmentController {

    private final DepartmentService departmentService;

    @GetMapping
    public ResponseEntity<ApiResponse<List<DepartmentResponse>>> getAllDepartments() {
        List<DepartmentResponse> departments = departmentService.getAllDepartments();
        return ResponseEntity.ok(
                ApiResponse.<List<DepartmentResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Departments fetched successfully.")
                        .data(departments)
                        .build()
        );
    }

    @GetMapping("/{departmentId}")
    public ResponseEntity<ApiResponse<DepartmentResponse>> getDepartmentById(@PathVariable Long departmentId) {
        DepartmentResponse department = departmentService.getDepartmentById(departmentId);
        return ResponseEntity.ok(
                ApiResponse.<DepartmentResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Department fetched successfully.")
                        .data(department)
                        .build()
        );
    }

    @PostMapping
    public ResponseEntity<ApiResponse<DepartmentResponse>> createDepartment(@RequestBody @Valid DepartmentRequest request) {
        DepartmentResponse response = departmentService.createDepartment(request);
        return ResponseEntity.status(HttpStatus.CREATED).body(
                ApiResponse.<DepartmentResponse>builder()
                        .success(true)
                        .status(201)
                        .message("Department created successfully.")
                        .data(response)
                        .build()
        );
    }

    @PutMapping("/{departmentId}")
    public ResponseEntity<ApiResponse<DepartmentResponse>> updateDepartment(
            @PathVariable Long departmentId,
            @RequestBody @Valid DepartmentRequest request
    ) {
        DepartmentResponse response = departmentService.updateDepartment(departmentId, request);
        return ResponseEntity.ok(
                ApiResponse.<DepartmentResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Department updated successfully.")
                        .data(response)
                        .build()
        );
    }

    @DeleteMapping("/{departmentId}")
    public ResponseEntity<ApiResponse<Void>> deleteDepartment(@PathVariable Long departmentId) {
        departmentService.deleteDepartment(departmentId);
        return ResponseEntity.ok(
                ApiResponse.<Void>builder()
                        .success(true)
                        .status(200)
                        .message("Department deleted successfully.")
                        .build()
        );
    }
}
