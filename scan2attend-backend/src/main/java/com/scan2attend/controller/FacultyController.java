package com.scan2attend.controller;

import com.scan2attend.dto.request.FacultyRequest;
import com.scan2attend.dto.response.ApiResponse;
import com.scan2attend.dto.response.FacultyResponse;
import com.scan2attend.service.FacultyService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.Valid;
import jakarta.validation.constraints.Positive;
import java.util.List;

@RestController
@RequestMapping("/api/faculty")
@RequiredArgsConstructor
@Validated
public class FacultyController {

    private final FacultyService facultyService;

    @GetMapping("/me")
    public ResponseEntity<ApiResponse<FacultyResponse>> getCurrentFaculty() {
        FacultyResponse currentFaculty = facultyService.getCurrentFaculty();
        return ResponseEntity.ok(
                ApiResponse.<FacultyResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Faculty profile fetched successfully.")
                        .data(currentFaculty)
                        .build()
        );
    }

    @GetMapping
    public ResponseEntity<ApiResponse<List<FacultyResponse>>> getAllFaculty() {
        List<FacultyResponse> facultyList = facultyService.getAllFaculty();
        return ResponseEntity.ok(
                ApiResponse.<List<FacultyResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Faculty members fetched successfully.")
                        .data(facultyList)
                        .build()
        );
    }

    @GetMapping("/{facultyId}")
    public ResponseEntity<ApiResponse<FacultyResponse>> getFacultyById(@PathVariable @Positive Long facultyId) {
        FacultyResponse faculty = facultyService.getFacultyById(facultyId);
        return ResponseEntity.ok(
                ApiResponse.<FacultyResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Faculty member fetched successfully.")
                        .data(faculty)
                        .build()
        );
    }

    @PostMapping
    public ResponseEntity<ApiResponse<FacultyResponse>> createFaculty(@RequestBody @Valid FacultyRequest request) {
        FacultyResponse response = facultyService.createFaculty(request);
        return ResponseEntity.status(HttpStatus.CREATED).body(
                ApiResponse.<FacultyResponse>builder()
                        .success(true)
                        .status(201)
                        .message("Faculty member created successfully.")
                        .data(response)
                        .build()
        );
    }

    @PutMapping("/{facultyId}")
    public ResponseEntity<ApiResponse<FacultyResponse>> updateFaculty(
            @PathVariable @Positive Long facultyId,
            @RequestBody @Valid FacultyRequest request
    ) {
        FacultyResponse response = facultyService.updateFaculty(facultyId, request);
        return ResponseEntity.ok(
                ApiResponse.<FacultyResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Faculty member updated successfully.")
                        .data(response)
                        .build()
        );
    }

    @DeleteMapping("/{facultyId}")
    public ResponseEntity<ApiResponse<Void>> deleteFaculty(@PathVariable @Positive Long facultyId) {
        facultyService.deleteFaculty(facultyId);
        return ResponseEntity.ok(
                ApiResponse.<Void>builder()
                        .success(true)
                        .status(200)
                        .message("Faculty member deleted successfully.")
                        .build()
        );
    }
}
