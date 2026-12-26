package com.scan2attend.controller;

import com.scan2attend.dto.request.AcademicYearRequest;
import com.scan2attend.dto.response.ApiResponse;
import com.scan2attend.dto.response.AcademicYearResponse;
import com.scan2attend.service.AcademicYearService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.Valid;
import jakarta.validation.constraints.Positive;
import java.util.List;

@RestController
@RequestMapping("/api/academic-years")
@RequiredArgsConstructor
@Validated
public class AcademicYearController {

    private final AcademicYearService academicYearService;

    @GetMapping
    public ResponseEntity<ApiResponse<List<AcademicYearResponse>>> getAllAcademicYears() {
        List<AcademicYearResponse> academicYears = academicYearService.getAllAcademicYears();
        return ResponseEntity.ok(
                ApiResponse.<List<AcademicYearResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Academic Years fetched successfully.")
                        .data(academicYears)
                        .build()
        );
    }

    @GetMapping("/{academicYearId}")
    public ResponseEntity<ApiResponse<AcademicYearResponse>> getAcademicYearById(@PathVariable @Positive Long academicYearId) {
        AcademicYearResponse academicYear = academicYearService.getAcademicYearById(academicYearId);
        return ResponseEntity.ok(
                ApiResponse.<AcademicYearResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Academic Year fetched successfully.")
                        .data(academicYear)
                        .build()
        );
    }

    @PostMapping
    public ResponseEntity<ApiResponse<AcademicYearResponse>> createAcademicYear(@RequestBody @Valid AcademicYearRequest request) {
        AcademicYearResponse response = academicYearService.createAcademicYear(request);
        return ResponseEntity.status(HttpStatus.CREATED).body(
                ApiResponse.<AcademicYearResponse>builder()
                        .success(true)
                        .status(201)
                        .message("Academic Year created successfully.")
                        .data(response)
                        .build()
        );
    }

    @PutMapping("/{academicYearId}")
    public ResponseEntity<ApiResponse<AcademicYearResponse>> updateAcademicYear(
            @PathVariable @Positive Long academicYearId,
            @RequestBody @Valid AcademicYearRequest request
    ) {
        AcademicYearResponse response = academicYearService.updateAcademicYear(academicYearId, request);
        return ResponseEntity.ok(
                ApiResponse.<AcademicYearResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Academic Year updated successfully.")
                        .data(response)
                        .build()
        );
    }

    @DeleteMapping("/{academicYearId}")
    public ResponseEntity<ApiResponse<Void>> deleteAcademicYear(@PathVariable @Positive Long academicYearId) {
        academicYearService.deleteAcademicYear(academicYearId);
        return ResponseEntity.ok(
                ApiResponse.<Void>builder()
                        .success(true)
                        .status(200)
                        .message("Academic Year deleted successfully.")
                        .build()
        );
    }
}
