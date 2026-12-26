package com.scan2attend.mapper;

import com.scan2attend.dto.request.SemesterRequest;
import com.scan2attend.dto.response.SemesterResponse;
import com.scan2attend.entity.Semester;
import org.springframework.stereotype.Component;

@Component
public class SemesterMapper {

    public SemesterResponse toResponse(Semester semester) {
        if (semester == null) return null;
        return SemesterResponse.builder()
                .semesterId(semester.getSemesterId())
                .semesterNumber(semester.getSemesterNumber())
                .semesterLabel(semester.getSemesterLabel())
                .build();
    }

    public Semester toEntity(SemesterRequest request) {
        if (request == null) return null;
        return Semester.builder()
                .semesterNumber(request.getSemesterNumber())
                .semesterLabel(request.getSemesterLabel())
                .build();
    }

    public void updateEntity(SemesterRequest request, Semester semester) {
        if (request == null || semester == null) return;
        semester.setSemesterNumber(request.getSemesterNumber());
        semester.setSemesterLabel(request.getSemesterLabel());
    }
}
