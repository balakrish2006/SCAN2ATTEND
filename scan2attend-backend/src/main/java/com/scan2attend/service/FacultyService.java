package com.scan2attend.service;

import com.scan2attend.dto.request.FacultyRequest;
import com.scan2attend.dto.response.FacultyResponse;

import java.util.List;

public interface FacultyService {
    FacultyResponse createFaculty(FacultyRequest request);
    FacultyResponse getFacultyById(Long id);
    FacultyResponse getFacultyByUserId(Long userId);
    List<FacultyResponse> getAllFaculty();
    FacultyResponse updateFaculty(Long id, FacultyRequest request);
    void deleteFaculty(Long id);
    FacultyResponse getCurrentFaculty();
}
