package com.scan2attend.service.impl;

import com.scan2attend.dto.request.SemesterRequest;
import com.scan2attend.dto.response.SemesterResponse;
import com.scan2attend.entity.Semester;
import com.scan2attend.exception.BadRequestException;
import com.scan2attend.exception.ResourceNotFoundException;
import com.scan2attend.mapper.SemesterMapper;
import com.scan2attend.repository.SemesterRepository;
import com.scan2attend.service.SemesterService;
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
public class SemesterServiceImpl implements SemesterService {

    private final SemesterRepository semesterRepository;
    private final SemesterMapper semesterMapper;

    @Override
    @Transactional
    public SemesterResponse createSemester(SemesterRequest request) {
        log.info("Creating semester number: {}", request.getSemesterNumber());
        boolean exists = semesterRepository.findAll().stream()
                .anyMatch(s -> s.getSemesterNumber().equals(request.getSemesterNumber()));
        if (exists) {
            log.warn("Semester number already exists: {}", request.getSemesterNumber());
            throw new BadRequestException("Semester number already exists");
        }

        Semester semester = semesterMapper.toEntity(request);
        Semester savedSemester = semesterRepository.save(semester);
        log.info("Semester created successfully with ID: {}", savedSemester.getSemesterId());
        return semesterMapper.toResponse(savedSemester);
    }

    @Override
    public SemesterResponse getSemesterById(Long id) {
        log.info("Fetching semester by ID: {}", id);
        Semester semester = semesterRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Semester not found with ID: " + id));
        return semesterMapper.toResponse(semester);
    }

    @Override
    public List<SemesterResponse> getAllSemesters() {
        log.info("Fetching all semesters");
        return semesterRepository.findAll().stream()
                .map(semesterMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    @Transactional
    public SemesterResponse updateSemester(Long id, SemesterRequest request) {
        log.info("Updating semester ID: {}", id);
        Semester semester = semesterRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Semester not found with ID: " + id));

        boolean exists = semesterRepository.findAll().stream()
                .anyMatch(s -> !s.getSemesterId().equals(id) && s.getSemesterNumber().equals(request.getSemesterNumber()));
        if (exists) {
            log.warn("Semester number already in use: {}", request.getSemesterNumber());
            throw new BadRequestException("Semester number already in use");
        }

        semesterMapper.updateEntity(request, semester);
        Semester updatedSemester = semesterRepository.save(semester);
        log.info("Semester updated successfully with ID: {}", updatedSemester.getSemesterId());
        return semesterMapper.toResponse(updatedSemester);
    }

    @Override
    @Transactional
    public void deleteSemester(Long id) {
        log.info("Deleting semester ID: {}", id);
        Semester semester = semesterRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Semester not found with ID: " + id));
        semesterRepository.delete(semester);
        log.info("Semester deleted successfully with ID: {}", id);
    }
}
