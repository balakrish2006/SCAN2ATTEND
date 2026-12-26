package com.scan2attend.controller;

import com.scan2attend.dto.request.SubjectAllocationRequest;
import com.scan2attend.dto.response.ApiResponse;
import com.scan2attend.dto.response.SubjectAllocationResponse;
import com.scan2attend.service.SubjectAllocationService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.Valid;
import jakarta.validation.constraints.Positive;
import java.util.List;

@RestController
@RequestMapping("/api/subject-allocations")
@RequiredArgsConstructor
@Validated
public class SubjectAllocationController {

    private final SubjectAllocationService subjectAllocationService;

    @GetMapping("/my/active")
    public ResponseEntity<ApiResponse<List<SubjectAllocationResponse>>> getMyActiveAllocations() {
        List<SubjectAllocationResponse> allocations = subjectAllocationService.getMyActiveAllocations();
        return ResponseEntity.ok(
                ApiResponse.<List<SubjectAllocationResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Your active subject allocations fetched successfully.")
                        .data(allocations)
                        .build()
        );
    }

    @GetMapping
    public ResponseEntity<ApiResponse<List<SubjectAllocationResponse>>> getAllSubjectAllocations() {
        List<SubjectAllocationResponse> allocations = subjectAllocationService.getAllSubjectAllocations();
        return ResponseEntity.ok(
                ApiResponse.<List<SubjectAllocationResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("All subject allocations fetched successfully.")
                        .data(allocations)
                        .build()
        );
    }

    @GetMapping("/{allocationId}")
    public ResponseEntity<ApiResponse<SubjectAllocationResponse>> getSubjectAllocationById(
            @PathVariable @Positive Long allocationId
    ) {
        SubjectAllocationResponse allocation = subjectAllocationService.getSubjectAllocationById(allocationId);
        return ResponseEntity.ok(
                ApiResponse.<SubjectAllocationResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Subject allocation fetched successfully.")
                        .data(allocation)
                        .build()
        );
    }

    @PostMapping
    public ResponseEntity<ApiResponse<SubjectAllocationResponse>> createSubjectAllocation(
            @RequestBody @Valid SubjectAllocationRequest request
    ) {
        SubjectAllocationResponse response = subjectAllocationService.createSubjectAllocation(request);
        return ResponseEntity.status(HttpStatus.CREATED).body(
                ApiResponse.<SubjectAllocationResponse>builder()
                        .success(true)
                        .status(201)
                        .message("Subject allocation created successfully.")
                        .data(response)
                        .build()
        );
    }

    @PutMapping("/{allocationId}")
    public ResponseEntity<ApiResponse<SubjectAllocationResponse>> updateSubjectAllocation(
            @PathVariable @Positive Long allocationId,
            @RequestBody @Valid SubjectAllocationRequest request
    ) {
        SubjectAllocationResponse response = subjectAllocationService.updateSubjectAllocation(allocationId, request);
        return ResponseEntity.ok(
                ApiResponse.<SubjectAllocationResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Subject allocation updated successfully.")
                        .data(response)
                        .build()
        );
    }

    @DeleteMapping("/{allocationId}")
    public ResponseEntity<ApiResponse<Void>> deleteSubjectAllocation(@PathVariable @Positive Long allocationId) {
        subjectAllocationService.deleteSubjectAllocation(allocationId);
        return ResponseEntity.ok(
                ApiResponse.<Void>builder()
                        .success(true)
                        .status(200)
                        .message("Subject Allocation deleted successfully.")
                        .build()
        );
    }

    @GetMapping("/faculty/{facultyId}")
    public ResponseEntity<ApiResponse<List<SubjectAllocationResponse>>> getAllocationsByFaculty(
            @PathVariable @Positive Long facultyId
    ) {
        List<SubjectAllocationResponse> allocations = subjectAllocationService.getAllocationsByFaculty(facultyId);
        return ResponseEntity.ok(
                ApiResponse.<List<SubjectAllocationResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Subject allocations for faculty fetched successfully.")
                        .data(allocations)
                        .build()
        );
    }

    @GetMapping("/section/{sectionId}")
    public ResponseEntity<ApiResponse<List<SubjectAllocationResponse>>> getAllocationsBySection(
            @PathVariable @Positive Long sectionId
    ) {
        List<SubjectAllocationResponse> allocations = subjectAllocationService.getAllocationsBySection(sectionId);
        return ResponseEntity.ok(
                ApiResponse.<List<SubjectAllocationResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Subject allocations for section fetched successfully.")
                        .data(allocations)
                        .build()
        );
    }

    @GetMapping("/subject/{subjectId}")
    public ResponseEntity<ApiResponse<List<SubjectAllocationResponse>>> getAllocationsBySubject(
            @PathVariable @Positive Long subjectId
    ) {
        List<SubjectAllocationResponse> allocations = subjectAllocationService.getAllocationsBySubject(subjectId);
        return ResponseEntity.ok(
                ApiResponse.<List<SubjectAllocationResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Subject allocations for subject fetched successfully.")
                        .data(allocations)
                        .build()
        );
    }

    @GetMapping("/academic-year/{academicYearId}")
    public ResponseEntity<ApiResponse<List<SubjectAllocationResponse>>> getAllocationsByAcademicYear(
            @PathVariable @Positive Long academicYearId
    ) {
        List<SubjectAllocationResponse> allocations = subjectAllocationService.getAllocationsByAcademicYear(academicYearId);
        return ResponseEntity.ok(
                ApiResponse.<List<SubjectAllocationResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Subject allocations for academic year fetched successfully.")
                        .data(allocations)
                        .build()
        );
    }
}
