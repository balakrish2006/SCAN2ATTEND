package com.scan2attend.service.impl;

import com.scan2attend.dto.request.FacultyRequest;
import com.scan2attend.dto.response.FacultyResponse;
import com.scan2attend.entity.Department;
import com.scan2attend.entity.Faculty;
import com.scan2attend.entity.User;
import com.scan2attend.exception.BadRequestException;
import com.scan2attend.exception.ResourceNotFoundException;
import com.scan2attend.mapper.FacultyMapper;
import com.scan2attend.repository.DepartmentRepository;
import com.scan2attend.repository.FacultyRepository;
import com.scan2attend.repository.UserRepository;
import com.scan2attend.repository.SubjectAllocationRepository;
import com.scan2attend.service.FacultyService;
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
public class FacultyServiceImpl implements FacultyService {

    private final FacultyRepository facultyRepository;
    private final UserRepository userRepository;
    private final DepartmentRepository departmentRepository;
    private final SubjectAllocationRepository subjectAllocationRepository;
    private final FacultyMapper facultyMapper;

    @Override
    @Transactional
    public FacultyResponse createFaculty(FacultyRequest request) {
        log.info("Creating faculty record for employee ID: {}", request.getEmployeeId());
        if (facultyRepository.existsByEmployeeId(request.getEmployeeId())) {
            log.warn("Employee ID already exists: {}", request.getEmployeeId());
            throw new BadRequestException("Employee ID already exists");
        }

        User user = userRepository.findById(request.getUserId())
                .orElseThrow(() -> new ResourceNotFoundException("User not found with ID: " + request.getUserId()));

        facultyRepository.findByUserUserId(request.getUserId())
                .ifPresent(f -> {
                    throw new BadRequestException("Faculty record already exists for this User");
                });

        Department department = departmentRepository.findById(request.getDepartmentId())
                .orElseThrow(() -> new ResourceNotFoundException("Department not found with ID: " + request.getDepartmentId()));

        Faculty faculty = facultyMapper.toEntity(request);
        faculty.setUser(user);
        faculty.setDepartment(department);

        Faculty savedFaculty = facultyRepository.save(faculty);
        log.info("Faculty record created successfully with ID: {}", savedFaculty.getFacultyId());
        return facultyMapper.toResponse(savedFaculty);
    }

    @Override
    public FacultyResponse getFacultyById(Long id) {
        log.info("Fetching faculty record by ID: {}", id);
        Faculty faculty = facultyRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Faculty record not found with ID: " + id));
        return facultyMapper.toResponse(faculty);
    }

    @Override
    public FacultyResponse getFacultyByUserId(Long userId) {
        log.info("Fetching faculty record by User ID: {}", userId);
        Faculty faculty = facultyRepository.findByUserUserId(userId)
                .orElseThrow(() -> new ResourceNotFoundException("Faculty record not found for User ID: " + userId));
        return facultyMapper.toResponse(faculty);
    }

    @Override
    public List<FacultyResponse> getAllFaculty() {
        log.info("Fetching all faculty records");
        return facultyRepository.findAll().stream()
                .map(facultyMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    @Transactional
    public FacultyResponse updateFaculty(Long id, FacultyRequest request) {
        log.info("Updating faculty record ID: {}", id);
        Faculty faculty = facultyRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Faculty record not found with ID: " + id));

        facultyRepository.findByEmployeeId(request.getEmployeeId())
                .ifPresent(existing -> {
                    if (!existing.getFacultyId().equals(id)) {
                        log.warn("Employee ID already exists: {}", request.getEmployeeId());
                        throw new BadRequestException("Employee ID already in use");
                    }
                });

        Department department = departmentRepository.findById(request.getDepartmentId())
                .orElseThrow(() -> new ResourceNotFoundException("Department not found with ID: " + request.getDepartmentId()));

        facultyMapper.updateEntity(request, faculty);
        faculty.setDepartment(department);

        Faculty updatedFaculty = facultyRepository.save(faculty);
        log.info("Faculty record updated successfully with ID: {}", updatedFaculty.getFacultyId());
        return facultyMapper.toResponse(updatedFaculty);
    }

    @Override
    @Transactional
    public void deleteFaculty(Long id) {
        log.info("Deleting faculty record ID: {}", id);
        Faculty faculty = facultyRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Faculty record not found with ID: " + id));

        // Programmatic exists check on subject allocation repository
        if (subjectAllocationRepository.existsByFacultyFacultyId(id)) {
            log.warn("Cannot delete faculty ID {} because they have associated subject allocations", id);
            throw new BadRequestException("Cannot delete faculty because attendance or subject allocation records are associated with this faculty.");
        }

        User user = faculty.getUser();
        facultyRepository.delete(faculty);
        if (user != null) {
            userRepository.delete(user);
        }
        log.info("Faculty record and associated user deleted successfully with ID: {}", id);
    }

    @Override
    public FacultyResponse getCurrentFaculty() {
        String email = org.springframework.security.core.context.SecurityContextHolder.getContext().getAuthentication().getName();
        log.info("Fetching current faculty profile for email: {}", email);
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));
        Faculty faculty = facultyRepository.findByUserUserId(user.getUserId())
                .orElseThrow(() -> new ResourceNotFoundException("Faculty profile not found for user"));
        return facultyMapper.toResponse(faculty);
    }
}
