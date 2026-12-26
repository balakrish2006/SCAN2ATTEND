package com.scan2attend.service;

import com.scan2attend.dto.request.SubjectRequest;
import com.scan2attend.dto.response.SubjectResponse;

import java.util.List;

public interface SubjectService {
    SubjectResponse createSubject(SubjectRequest request);
    SubjectResponse getSubjectById(Long id);
    SubjectResponse getSubjectByCode(String code);
    List<SubjectResponse> getAllSubjects();
    SubjectResponse updateSubject(Long id, SubjectRequest request);
    void deleteSubject(Long id);
}
