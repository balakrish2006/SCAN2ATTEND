package com.scan2attend.service.impl;

import com.scan2attend.dto.request.SubjectAllocationRequest;
import com.scan2attend.dto.response.SubjectAllocationResponse;
import com.scan2attend.entity.*;
import com.scan2attend.exception.BadRequestException;
import com.scan2attend.exception.ResourceNotFoundException;
import com.scan2attend.mapper.SubjectAllocationMapper;
import com.scan2attend.repository.*;
import com.scan2attend.service.SubjectAllocationService;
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
public class SubjectAllocationServiceImpl implements SubjectAllocationService {

    private final SubjectAllocationRepository allocationRepository;
    private final SubjectRepository subjectRepository;
    private final FacultyRepository facultyRepository;
    private final AcademicYearRepository academicYearRepository;
    private final SectionRepository sectionRepository;
    private final UserRepository userRepository;
    private final AttendanceSessionRepository attendanceSessionRepository;
    private final SubjectAllocationMapper allocationMapper;

    @Override
    @Transactional
    public SubjectAllocationResponse createSubjectAllocation(SubjectAllocationRequest request) {
        log.info("Creating subject allocation: subject ID: {} to section ID: {}", request.getSubjectId(), request.getSectionId());

        boolean exists = allocationRepository.existsBySubjectSubjectIdAndAcademicYearAcademicYearIdAndSectionSectionId(
                request.getSubjectId(), request.getAcademicYearId(), request.getSectionId());
        if (exists) {
            log.warn("Subject allocation already exists for subject ID: {} in academic year ID: {} and section ID: {}",
                    request.getSubjectId(), request.getAcademicYearId(), request.getSectionId());
            throw new BadRequestException("A subject allocation already exists for this subject, academic year, and section.");
        }

        Subject subject = subjectRepository.findById(request.getSubjectId())
                .orElseThrow(() -> new ResourceNotFoundException("Subject not found"));
        Faculty faculty = facultyRepository.findById(request.getFacultyId())
                .orElseThrow(() -> new ResourceNotFoundException("Faculty not found"));
        AcademicYear academicYear = academicYearRepository.findById(request.getAcademicYearId())
                .orElseThrow(() -> new ResourceNotFoundException("Academic year not found"));
        Section section = sectionRepository.findById(request.getSectionId())
                .orElseThrow(() -> new ResourceNotFoundException("Section not found"));

        SubjectAllocation allocation = allocationMapper.toEntity(request);
        allocation.setSubject(subject);
        allocation.setFaculty(faculty);
        allocation.setAcademicYear(academicYear);
        allocation.setSection(section);

        SubjectAllocation saved = allocationRepository.save(allocation);
        log.info("Subject allocated successfully. Allocation ID: {}", saved.getAllocationId());
        return allocationMapper.toResponse(saved);
    }

    @Override
    public SubjectAllocationResponse getSubjectAllocationById(Long id) {
        log.info("Fetching subject allocation by ID: {}", id);
        SubjectAllocation allocation = allocationRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Subject allocation not found"));
        return allocationMapper.toResponse(allocation);
    }

    @Override
    public List<SubjectAllocationResponse> getAllSubjectAllocations() {
        log.info("Fetching all subject allocations");
        return allocationRepository.findAll().stream()
                .map(allocationMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    @Transactional
    public SubjectAllocationResponse updateSubjectAllocation(Long id, SubjectAllocationRequest request) {
        log.info("Updating subject allocation ID: {}", id);
        SubjectAllocation allocation = allocationRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Subject allocation not found"));

        // Check for duplicates on update
        allocationRepository.findBySubjectSubjectIdAndAcademicYearAcademicYearIdAndSectionSectionId(
                request.getSubjectId(), request.getAcademicYearId(), request.getSectionId())
                .ifPresent(existing -> {
                    if (!existing.getAllocationId().equals(id)) {
                        throw new BadRequestException("A subject allocation already exists for this subject, academic year, and section.");
                    }
                });

        Subject subject = subjectRepository.findById(request.getSubjectId())
                .orElseThrow(() -> new ResourceNotFoundException("Subject not found"));
        Faculty faculty = facultyRepository.findById(request.getFacultyId())
                .orElseThrow(() -> new ResourceNotFoundException("Faculty not found"));
        AcademicYear academicYear = academicYearRepository.findById(request.getAcademicYearId())
                .orElseThrow(() -> new ResourceNotFoundException("Academic year not found"));
        Section section = sectionRepository.findById(request.getSectionId())
                .orElseThrow(() -> new ResourceNotFoundException("Section not found"));

        allocation.setSubject(subject);
        allocation.setFaculty(faculty);
        allocation.setAcademicYear(academicYear);
        allocation.setSection(section);

        SubjectAllocation updated = allocationRepository.save(allocation);
        log.info("Subject allocation updated successfully. Allocation ID: {}", updated.getAllocationId());
        return allocationMapper.toResponse(updated);
    }

    @Override
    @Transactional
    public void deleteSubjectAllocation(Long id) {
        log.info("Deleting subject allocation ID: {}", id);
        SubjectAllocation allocation = allocationRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Subject allocation not found"));

        // Check for associated attendance sessions
        if (attendanceSessionRepository.existsBySubjectAllocationAllocationId(id)) {
            log.warn("Cannot delete subject allocation ID {} because attendance sessions are associated with it", id);
            throw new BadRequestException("This subject allocation cannot be deleted because attendance sessions or records are associated with it.");
        }

        allocationRepository.delete(allocation);
        log.info("Subject allocation deleted successfully with ID: {}", id);
    }

    @Override
    public List<SubjectAllocationResponse> getMyActiveAllocations() {
        String email = org.springframework.security.core.context.SecurityContextHolder.getContext().getAuthentication().getName();
        log.info("Fetching active subject allocations for current user email: {}", email);
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));
        Faculty faculty = facultyRepository.findByUserUserId(user.getUserId())
                .orElseThrow(() -> new ResourceNotFoundException("Faculty profile not found for user"));
        return allocationRepository.findByFacultyFacultyIdAndAcademicYearIsCurrentTrue(faculty.getFacultyId()).stream()
                .map(allocationMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    public List<SubjectAllocationResponse> getAllocationsByFaculty(Long facultyId) {
        log.info("Fetching allocations for faculty ID: {}", facultyId);
        return allocationRepository.findByFacultyFacultyId(facultyId).stream()
                .map(allocationMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    public List<SubjectAllocationResponse> getAllocationsBySection(Long sectionId) {
        log.info("Fetching allocations for section ID: {}", sectionId);
        return allocationRepository.findBySectionSectionId(sectionId).stream()
                .map(allocationMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    public List<SubjectAllocationResponse> getAllocationsBySubject(Long subjectId) {
        log.info("Fetching allocations for subject ID: {}", subjectId);
        return allocationRepository.findBySubjectSubjectId(subjectId).stream()
                .map(allocationMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    public List<SubjectAllocationResponse> getAllocationsByAcademicYear(Long academicYearId) {
        log.info("Fetching allocations for academic year ID: {}", academicYearId);
        return allocationRepository.findByAcademicYearAcademicYearId(academicYearId).stream()
                .map(allocationMapper::toResponse)
                .collect(Collectors.toList());
    }
}
