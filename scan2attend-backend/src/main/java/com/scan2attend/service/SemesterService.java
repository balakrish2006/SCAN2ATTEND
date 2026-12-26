package com.scan2attend.service;

import com.scan2attend.dto.request.SemesterRequest;
import com.scan2attend.dto.response.SemesterResponse;

import java.util.List;

public interface SemesterService {
    SemesterResponse createSemester(SemesterRequest request);
    SemesterResponse getSemesterById(Long id);
    List<SemesterResponse> getAllSemesters();
    SemesterResponse updateSemester(Long id, SemesterRequest request);
    void deleteSemester(Long id);
}
