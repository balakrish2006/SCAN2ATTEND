package com.scan2attend.mapper;

import com.scan2attend.dto.request.StudentSemesterEnrollmentRequest;
import com.scan2attend.dto.response.StudentSemesterEnrollmentResponse;
import com.scan2attend.entity.StudentSemesterEnrollment;
import org.springframework.stereotype.Component;

@Component
public class StudentSemesterEnrollmentMapper {

    public StudentSemesterEnrollmentResponse toResponse(StudentSemesterEnrollment enrollment) {
        if (enrollment == null) return null;
        String studentName = "";
        String registerNumber = "";
        if (enrollment.getStudent() != null) {
            registerNumber = enrollment.getStudent().getRegisterNumber();
            if (enrollment.getStudent().getUser() != null) {
                studentName = enrollment.getStudent().getUser().getFirstName() + " " +
                        (enrollment.getStudent().getUser().getLastName() != null ? enrollment.getStudent().getUser().getLastName() : "");
                studentName = studentName.trim();
            }
        }

        return StudentSemesterEnrollmentResponse.builder()
                .enrollmentId(enrollment.getEnrollmentId())
                .studentId(enrollment.getStudent() != null ? enrollment.getStudent().getStudentId() : null)
                .registerNumber(registerNumber)
                .studentName(studentName)
                .academicYearId(enrollment.getAcademicYear() != null ? enrollment.getAcademicYear().getAcademicYearId() : null)
                .academicYearLabel(enrollment.getAcademicYear() != null ? enrollment.getAcademicYear().getLabel() : null)
                .semesterId(enrollment.getSemester() != null ? enrollment.getSemester().getSemesterId() : null)
                .semesterNumber(enrollment.getSemester() != null ? enrollment.getSemester().getSemesterNumber() : null)
                .sectionId(enrollment.getSection() != null ? enrollment.getSection().getSectionId() : null)
                .sectionName(enrollment.getSection() != null ? enrollment.getSection().getSectionName() : null)
                .enrollmentStatus(enrollment.getEnrollmentStatus())
                .build();
    }

    public StudentSemesterEnrollment toEntity(StudentSemesterEnrollmentRequest request) {
        if (request == null) return null;
        return StudentSemesterEnrollment.builder()
                .enrollmentStatus(request.getEnrollmentStatus())
                .build();
    }

    public void updateEntity(StudentSemesterEnrollmentRequest request, StudentSemesterEnrollment enrollment) {
        if (request == null || enrollment == null) return;
        enrollment.setEnrollmentStatus(request.getEnrollmentStatus());
    }
}
