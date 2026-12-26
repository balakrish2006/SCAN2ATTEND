package com.scan2attend.service;

import com.scan2attend.dto.request.AcademicYearRequest;
import com.scan2attend.dto.response.AcademicYearResponse;

import java.util.List;

public interface AcademicYearService {
    AcademicYearResponse createAcademicYear(AcademicYearRequest request);
    AcademicYearResponse getAcademicYearById(Long id);
    List<AcademicYearResponse> getAllAcademicYears();
    AcademicYearResponse updateAcademicYear(Long id, AcademicYearRequest request);
    void deleteAcademicYear(Long id);
}
