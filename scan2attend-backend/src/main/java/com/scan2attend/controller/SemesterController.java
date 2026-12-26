package com.scan2attend.controller;

import com.scan2attend.dto.request.SemesterRequest;
import com.scan2attend.dto.response.ApiResponse;
import com.scan2attend.dto.response.SemesterResponse;
import com.scan2attend.service.SemesterService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.Valid;
import jakarta.validation.constraints.Positive;
import java.util.List;

@RestController
@RequestMapping("/api/semesters")
@RequiredArgsConstructor
@Validated
public class SemesterController {

    private final SemesterService semesterService;

    @GetMapping
    public ResponseEntity<ApiResponse<List<SemesterResponse>>> getAllSemesters() {
        List<SemesterResponse> semesters = semesterService.getAllSemesters();
        return ResponseEntity.ok(
                ApiResponse.<List<SemesterResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Semesters fetched successfully.")
                        .data(semesters)
                        .build()
        );
    }

    @GetMapping("/{semesterId}")
    public ResponseEntity<ApiResponse<SemesterResponse>> getSemesterById(@PathVariable @Positive Long semesterId) {
        SemesterResponse semester = semesterService.getSemesterById(semesterId);
        return ResponseEntity.ok(
                ApiResponse.<SemesterResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Semester fetched successfully.")
                        .data(semester)
                        .build()
        );
    }

    @PostMapping
    public ResponseEntity<ApiResponse<SemesterResponse>> createSemester(@RequestBody @Valid SemesterRequest request) {
        SemesterResponse response = semesterService.createSemester(request);
        return ResponseEntity.status(HttpStatus.CREATED).body(
                ApiResponse.<SemesterResponse>builder()
                        .success(true)
                        .status(201)
                        .message("Semester created successfully.")
                        .data(response)
                        .build()
        );
    }

    @PutMapping("/{semesterId}")
    public ResponseEntity<ApiResponse<SemesterResponse>> updateSemester(
            @PathVariable @Positive Long semesterId,
            @RequestBody @Valid SemesterRequest request
    ) {
        SemesterResponse response = semesterService.updateSemester(semesterId, request);
        return ResponseEntity.ok(
                ApiResponse.<SemesterResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Semester updated successfully.")
                        .data(response)
                        .build()
        );
    }

    @DeleteMapping("/{semesterId}")
    public ResponseEntity<ApiResponse<Void>> deleteSemester(@PathVariable @Positive Long semesterId) {
        semesterService.deleteSemester(semesterId);
        return ResponseEntity.ok(
                ApiResponse.<Void>builder()
                        .success(true)
                        .status(200)
                        .message("Semester deleted successfully.")
                        .build()
        );
    }
}
