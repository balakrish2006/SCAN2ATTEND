package com.scan2attend.controller;

import com.scan2attend.dto.request.StudentRequest;
import com.scan2attend.dto.response.ApiResponse;
import com.scan2attend.dto.response.StudentResponse;
import com.scan2attend.service.StudentService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.Valid;
import jakarta.validation.constraints.Positive;
import java.util.List;

@RestController
@RequestMapping("/api/students")
@RequiredArgsConstructor
@Validated
public class StudentController {

    private final StudentService studentService;

    @GetMapping("/me")
    public ResponseEntity<ApiResponse<StudentResponse>> getCurrentStudent() {
        StudentResponse currentStudent = studentService.getCurrentStudent();
        return ResponseEntity.ok(
                ApiResponse.<StudentResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Student profile fetched successfully.")
                        .data(currentStudent)
                        .build()
        );
    }

    @GetMapping
    public ResponseEntity<ApiResponse<List<StudentResponse>>> getAllStudents() {
        List<StudentResponse> students = studentService.getAllStudents();
        return ResponseEntity.ok(
                ApiResponse.<List<StudentResponse>>builder()
                        .success(true)
                        .status(200)
                        .message("Students fetched successfully.")
                        .data(students)
                        .build()
        );
    }

    @GetMapping("/{studentId}")
    public ResponseEntity<ApiResponse<StudentResponse>> getStudentById(@PathVariable @Positive Long studentId) {
        StudentResponse student = studentService.getStudentById(studentId);
        return ResponseEntity.ok(
                ApiResponse.<StudentResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Student fetched successfully.")
                        .data(student)
                        .build()
        );
    }

    @GetMapping("/register-number/{registerNumber}")
    public ResponseEntity<ApiResponse<StudentResponse>> getStudentByRegisterNumber(@PathVariable String registerNumber) {
        StudentResponse student = studentService.getStudentByRegisterNumber(registerNumber);
        return ResponseEntity.ok(
                ApiResponse.<StudentResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Student fetched successfully.")
                        .data(student)
                        .build()
        );
    }

    @PutMapping("/{studentId}")
    public ResponseEntity<ApiResponse<StudentResponse>> updateStudent(
            @PathVariable @Positive Long studentId,
            @RequestBody @Valid StudentRequest request
    ) {
        StudentResponse response = studentService.updateStudent(studentId, request);
        return ResponseEntity.ok(
                ApiResponse.<StudentResponse>builder()
                        .success(true)
                        .status(200)
                        .message("Student updated successfully.")
                        .data(response)
                        .build()
        );
    }

    @DeleteMapping("/{studentId}")
    public ResponseEntity<ApiResponse<Void>> deleteStudent(@PathVariable @Positive Long studentId) {
        studentService.deleteStudent(studentId);
        return ResponseEntity.ok(
                ApiResponse.<Void>builder()
                        .success(true)
                        .status(200)
                        .message("Student deleted successfully.")
                        .build()
        );
    }
}
