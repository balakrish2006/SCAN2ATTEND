package com.scan2attend.service;

import com.scan2attend.dto.request.StudentSemesterEnrollmentRequest;
import com.scan2attend.dto.response.StudentSemesterEnrollmentResponse;
import com.scan2attend.enums.EnrollmentStatus;

import java.util.List;

public interface StudentSemesterEnrollmentService {
    StudentSemesterEnrollmentResponse enrollStudent(StudentSemesterEnrollmentRequest request);
    StudentSemesterEnrollmentResponse promoteStudent(Long studentId, Long targetSemesterId, Long targetAcademicYearId);
    StudentSemesterEnrollmentResponse transferSection(Long studentId, Long targetSectionId);
    StudentSemesterEnrollmentResponse getCurrentEnrollment(Long studentId);
    List<StudentSemesterEnrollmentResponse> getEnrollmentHistory(Long studentId);
    StudentSemesterEnrollmentResponse getEnrollmentById(Long id);
    List<StudentSemesterEnrollmentResponse> getAllEnrollments();
    StudentSemesterEnrollmentResponse updateEnrollmentStatus(Long id, EnrollmentStatus status);
    void deleteEnrollment(Long id);
}
