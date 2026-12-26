package com.scan2attend.service;

import com.scan2attend.dto.request.SectionRequest;
import com.scan2attend.dto.response.SectionResponse;

import java.util.List;

public interface SectionService {
    SectionResponse createSection(SectionRequest request);
    SectionResponse getSectionById(Long id);
    List<SectionResponse> getAllSections();
    SectionResponse updateSection(Long id, SectionRequest request);
    void deleteSection(Long id);
}
