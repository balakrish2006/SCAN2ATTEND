package com.scan2attend.controller;

import com.scan2attend.dto.request.SubjectRequest;
import com.scan2attend.dto.response.ApiResponse;
import com.scan2attend.dto.response.SubjectResponse;
import com.scan2attend.service.SubjectService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Positive;
import jakarta.validation.constraints.Size;
import java.util.List;

@RestController
@RequestMapping("/api/subjects")
@RequiredArgsConstructor
@Validated
public class SubjectController {

    private final SubjectService subjectService;

    @GetMapping
    public ResponseEntity<ApiResponse<List<SubjectResponse>>> getAllSubjects() {
        List<SubjectResponse> subjects = subjectService.getAllSubjects();
        return ResponseEntity.ok(
                ApiResponse.<List<SubjectResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Subjects fetched successfully.")
                        .data(subjects)
                        .build()
        );
    }

    @GetMapping("/{subjectId}")
    public ResponseEntity<ApiResponse<SubjectResponse>> getSubjectById(@PathVariable @Positive Long subjectId) {
        SubjectResponse subject = subjectService.getSubjectById(subjectId);
        return ResponseEntity.ok(
                ApiResponse.<SubjectResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Subject fetched successfully.")
                        .data(subject)
                        .build()
        );
    }

    @GetMapping("/code/{subjectCode}")
    public ResponseEntity<ApiResponse<SubjectResponse>> getSubjectByCode(
            @PathVariable @NotBlank @Size(min = 2, max = 20) String subjectCode
    ) {
        SubjectResponse subject = subjectService.getSubjectByCode(subjectCode);
        return ResponseEntity.ok(
                ApiResponse.<SubjectResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Subject fetched successfully.")
                        .data(subject)
                        .build()
        );
    }

    @PostMapping
    public ResponseEntity<ApiResponse<SubjectResponse>> createSubject(@RequestBody @Valid SubjectRequest request) {
        SubjectResponse response = subjectService.createSubject(request);
        return ResponseEntity.status(HttpStatus.CREATED).body(
                ApiResponse.<SubjectResponse>builder()
                        .success(true)
                        .status(201)
                        .message("Subject created successfully.")
                        .data(response)
                        .build()
        );
    }

    @PutMapping("/{subjectId}")
    public ResponseEntity<ApiResponse<SubjectResponse>> updateSubject(
            @PathVariable @Positive Long subjectId,
            @RequestBody @Valid SubjectRequest request
    ) {
        SubjectResponse response = subjectService.updateSubject(subjectId, request);
        return ResponseEntity.ok(
                ApiResponse.<SubjectResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Subject updated successfully.")
                        .data(response)
                        .build()
        );
    }

    @DeleteMapping("/{subjectId}")
    public ResponseEntity<ApiResponse<Void>> deleteSubject(@PathVariable @Positive Long subjectId) {
        subjectService.deleteSubject(subjectId);
        return ResponseEntity.ok(
                ApiResponse.<Void>builder()
                        .success(true)
                        .status(200)
                        .message("Subject deleted successfully.")
                        .build()
        );
    }
}
