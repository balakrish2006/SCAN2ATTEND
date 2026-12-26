package com.scan2attend.service;

import com.scan2attend.dto.request.StudentRequest;
import com.scan2attend.dto.response.StudentResponse;

import java.util.List;

public interface StudentService {
    StudentResponse createStudent(StudentRequest request);
    StudentResponse getStudentById(Long id);
    StudentResponse getStudentByUserId(Long userId);
    StudentResponse getStudentByRegisterNumber(String regNo);
    List<StudentResponse> getAllStudents();
    StudentResponse updateStudent(Long id, StudentRequest request);
    void deleteStudent(Long id);
    StudentResponse getCurrentStudent();
}
