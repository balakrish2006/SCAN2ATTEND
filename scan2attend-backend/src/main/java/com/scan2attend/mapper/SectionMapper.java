package com.scan2attend.mapper;

import com.scan2attend.dto.request.SectionRequest;
import com.scan2attend.dto.response.SectionResponse;
import com.scan2attend.entity.Section;
import org.springframework.stereotype.Component;

@Component
public class SectionMapper {

    public SectionResponse toResponse(Section section) {
        if (section == null) return null;
        return SectionResponse.builder()
                .sectionId(section.getSectionId())
                .sectionName(section.getSectionName())
                .courseId(section.getCourse() != null ? section.getCourse().getCourseId() : null)
                .courseCode(section.getCourse() != null ? section.getCourse().getCourseCode() : null)
                .build();
    }

    public Section toEntity(SectionRequest request) {
        if (request == null) return null;
        return Section.builder()
                .sectionName(request.getSectionName())
                .build();
    }

    public void updateEntity(SectionRequest request, Section section) {
        if (request == null || section == null) return;
        section.setSectionName(request.getSectionName());
    }
}
