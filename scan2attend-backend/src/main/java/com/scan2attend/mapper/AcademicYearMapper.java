package com.scan2attend.mapper;

import com.scan2attend.dto.request.AcademicYearRequest;
import com.scan2attend.dto.response.AcademicYearResponse;
import com.scan2attend.entity.AcademicYear;
import org.springframework.stereotype.Component;

@Component
public class AcademicYearMapper {

    public AcademicYearResponse toResponse(AcademicYear academicYear) {
        if (academicYear == null) return null;
        return AcademicYearResponse.builder()
                .academicYearId(academicYear.getAcademicYearId())
                .startYear(academicYear.getStartYear())
                .endYear(academicYear.getEndYear())
                .label(academicYear.getLabel())
                .isCurrent(academicYear.getIsCurrent())
                .build();
    }

    public AcademicYear toEntity(AcademicYearRequest request) {
        if (request == null) return null;
        return AcademicYear.builder()
                .startYear(request.getStartYear())
                .endYear(request.getEndYear())
                .label(request.getLabel())
                .isCurrent(request.getIsCurrent())
                .build();
    }

    public void updateEntity(AcademicYearRequest request, AcademicYear academicYear) {
        if (request == null || academicYear == null) return;
        academicYear.setStartYear(request.getStartYear());
        academicYear.setEndYear(request.getEndYear());
        academicYear.setLabel(request.getLabel());
        academicYear.setIsCurrent(request.getIsCurrent());
    }
}
