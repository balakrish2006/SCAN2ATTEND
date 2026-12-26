package com.scan2attend.mapper;

import com.scan2attend.dto.request.SubjectRequest;
import com.scan2attend.dto.response.SubjectResponse;
import com.scan2attend.entity.Subject;
import org.springframework.stereotype.Component;

@Component
public class SubjectMapper {

    public SubjectResponse toResponse(Subject subject) {
        if (subject == null) return null;
        return SubjectResponse.builder()
                .subjectId(subject.getSubjectId())
                .courseId(subject.getCourse() != null ? subject.getCourse().getCourseId() : null)
                .courseCode(subject.getCourse() != null ? subject.getCourse().getCourseCode() : null)
                .subjectName(subject.getSubjectName())
                .subjectCode(subject.getSubjectCode())
                .semesterId(subject.getSemester() != null ? subject.getSemester().getSemesterId() : null)
                .semesterNumber(subject.getSemester() != null ? subject.getSemester().getSemesterNumber() : null)
                .build();
    }

    public Subject toEntity(SubjectRequest request) {
        if (request == null) return null;
        return Subject.builder()
                .subjectName(request.getSubjectName())
                .subjectCode(request.getSubjectCode())
                .build();
    }

    public void updateEntity(SubjectRequest request, Subject subject) {
        if (request == null || subject == null) return;
        subject.setSubjectName(request.getSubjectName());
        subject.setSubjectCode(request.getSubjectCode());
    }
}
