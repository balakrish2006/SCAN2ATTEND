package com.scan2attend.controller;

import com.scan2attend.dto.request.SectionRequest;
import com.scan2attend.dto.response.ApiResponse;
import com.scan2attend.dto.response.SectionResponse;
import com.scan2attend.service.SectionService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.Valid;
import jakarta.validation.constraints.Positive;
import java.util.List;

@RestController
@RequestMapping("/api/sections")
@RequiredArgsConstructor
@Validated
public class SectionController {

    private final SectionService sectionService;

    @GetMapping
    public ResponseEntity<ApiResponse<List<SectionResponse>>> getAllSections() {
        List<SectionResponse> sections = sectionService.getAllSections();
        return ResponseEntity.ok(
                ApiResponse.<List<SectionResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Sections fetched successfully.")
                        .data(sections)
                        .build()
        );
    }

    @GetMapping("/{sectionId}")
    public ResponseEntity<ApiResponse<SectionResponse>> getSectionById(@PathVariable @Positive Long sectionId) {
        SectionResponse section = sectionService.getSectionById(sectionId);
        return ResponseEntity.ok(
                ApiResponse.<SectionResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Section fetched successfully.")
                        .data(section)
                        .build()
        );
    }

    @PostMapping
    public ResponseEntity<ApiResponse<SectionResponse>> createSection(@RequestBody @Valid SectionRequest request) {
        SectionResponse response = sectionService.createSection(request);
        return ResponseEntity.status(HttpStatus.CREATED).body(
                ApiResponse.<SectionResponse>builder()
                        .success(true)
                        .status(201)
                        .message("Section created successfully.")
                        .data(response)
                        .build()
        );
    }

    @PutMapping("/{sectionId}")
    public ResponseEntity<ApiResponse<SectionResponse>> updateSection(
            @PathVariable @Positive Long sectionId,
            @RequestBody @Valid SectionRequest request
    ) {
        SectionResponse response = sectionService.updateSection(sectionId, request);
        return ResponseEntity.ok(
                ApiResponse.<SectionResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Section updated successfully.")
                        .data(response)
                        .build()
        );
    }

    @DeleteMapping("/{sectionId}")
    public ResponseEntity<ApiResponse<Void>> deleteSection(@PathVariable @Positive Long sectionId) {
        sectionService.deleteSection(sectionId);
        return ResponseEntity.ok(
                ApiResponse.<Void>builder()
                        .success(true)
                        .status(200)
                        .message("Section deleted successfully.")
                        .build()
        );
    }
}
