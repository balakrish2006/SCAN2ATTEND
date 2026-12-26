package com.scan2attend.service.impl;

import com.scan2attend.dto.request.SubjectRequest;
import com.scan2attend.dto.response.SubjectResponse;
import com.scan2attend.entity.Course;
import com.scan2attend.entity.Semester;
import com.scan2attend.entity.Subject;
import com.scan2attend.exception.BadRequestException;
import com.scan2attend.exception.ResourceNotFoundException;
import com.scan2attend.mapper.SubjectMapper;
import com.scan2attend.repository.CourseRepository;
import com.scan2attend.repository.SemesterRepository;
import com.scan2attend.repository.SubjectRepository;
import com.scan2attend.service.SubjectService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
@Transactional(readOnly = true)
public class SubjectServiceImpl implements SubjectService {

    private final SubjectRepository subjectRepository;
    private final CourseRepository courseRepository;
    private final SemesterRepository semesterRepository;
    private final SubjectMapper subjectMapper;

    @Override
    @Transactional
    public SubjectResponse createSubject(SubjectRequest request) {
        log.info("Creating subject record with code: {}", request.getSubjectCode());
        if (subjectRepository.findBySubjectCode(request.getSubjectCode()).isPresent()) {
            log.warn("Subject code already exists: {}", request.getSubjectCode());
            throw new BadRequestException("Subject code already exists");
        }

        Course course = courseRepository.findById(request.getCourseId())
                .orElseThrow(() -> new ResourceNotFoundException("Course not found with ID: " + request.getCourseId()));

        Semester semester = semesterRepository.findById(request.getSemesterId())
                .orElseThrow(() -> new ResourceNotFoundException("Semester not found with ID: " + request.getSemesterId()));

        Subject subject = subjectMapper.toEntity(request);
        subject.setCourse(course);
        subject.setSemester(semester);

        Subject savedSubject = subjectRepository.save(subject);
        log.info("Subject record created successfully with ID: {}", savedSubject.getSubjectId());
        return subjectMapper.toResponse(savedSubject);
    }

    @Override
    public SubjectResponse getSubjectById(Long id) {
        log.info("Fetching subject record by ID: {}", id);
        Subject subject = subjectRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Subject not found with ID: " + id));
        return subjectMapper.toResponse(subject);
    }

    @Override
    public SubjectResponse getSubjectByCode(String code) {
        log.info("Fetching subject record by code: {}", code);
        Subject subject = subjectRepository.findBySubjectCode(code)
                .orElseThrow(() -> new ResourceNotFoundException("Subject not found with code: " + code));
        return subjectMapper.toResponse(subject);
    }

    @Override
    public List<SubjectResponse> getAllSubjects() {
        log.info("Fetching all subject records");
        return subjectRepository.findAll().stream()
                .map(subjectMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    @Transactional
    public SubjectResponse updateSubject(Long id, SubjectRequest request) {
        log.info("Updating subject record ID: {}", id);
        Subject subject = subjectRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Subject not found with ID: " + id));

        subjectRepository.findBySubjectCode(request.getSubjectCode())
                .ifPresent(existing -> {
                    if (!existing.getSubjectId().equals(id)) {
                        log.warn("Subject code already exists: {}", request.getSubjectCode());
                        throw new BadRequestException("Subject code already in use");
                    }
                });

        Course course = courseRepository.findById(request.getCourseId())
                .orElseThrow(() -> new ResourceNotFoundException("Course not found with ID: " + request.getCourseId()));

        Semester semester = semesterRepository.findById(request.getSemesterId())
                .orElseThrow(() -> new ResourceNotFoundException("Semester not found with ID: " + request.getSemesterId()));

        subjectMapper.updateEntity(request, subject);
        subject.setCourse(course);
        subject.setSemester(semester);

        Subject updatedSubject = subjectRepository.save(subject);
        log.info("Subject record updated successfully with ID: {}", updatedSubject.getSubjectId());
        return subjectMapper.toResponse(updatedSubject);
    }

    @Override
    @Transactional
    public void deleteSubject(Long id) {
        log.info("Deleting subject record ID: {}", id);
        Subject subject = subjectRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Subject not found with ID: " + id));
        subjectRepository.delete(subject);
        log.info("Subject record deleted successfully with ID: {}", id);
    }
}
