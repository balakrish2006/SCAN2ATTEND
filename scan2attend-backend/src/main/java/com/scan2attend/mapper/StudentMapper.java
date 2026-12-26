package com.scan2attend.mapper;

import com.scan2attend.dto.request.StudentRequest;
import com.scan2attend.dto.response.StudentResponse;
import com.scan2attend.entity.Student;
import org.springframework.stereotype.Component;

@Component
public class StudentMapper {

    public StudentResponse toResponse(Student student) {
        if (student == null) return null;
        return StudentResponse.builder()
                .studentId(student.getStudentId())
                .userId(student.getUser() != null ? student.getUser().getUserId() : null)
                .registerNumber(student.getRegisterNumber())
                .courseId(student.getCourse() != null ? student.getCourse().getCourseId() : null)
                .courseCode(student.getCourse() != null ? student.getCourse().getCourseCode() : null)
                .email(student.getUser() != null ? student.getUser().getEmail() : null)
                .firstName(student.getUser() != null ? student.getUser().getFirstName() : null)
                .lastName(student.getUser() != null ? student.getUser().getLastName() : null)
                .build();
    }

    public Student toEntity(StudentRequest request) {
        if (request == null) return null;
        return Student.builder()
                .registerNumber(request.getRegisterNumber())
                .build();
    }

    public void updateEntity(StudentRequest request, Student student) {
        if (request == null || student == null) return;
        student.setRegisterNumber(request.getRegisterNumber());
    }
}
