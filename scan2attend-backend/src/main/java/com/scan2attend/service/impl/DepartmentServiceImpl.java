package com.scan2attend.service.impl;

import com.scan2attend.dto.request.DepartmentRequest;
import com.scan2attend.dto.response.DepartmentResponse;
import com.scan2attend.entity.Department;
import com.scan2attend.exception.BadRequestException;
import com.scan2attend.exception.ResourceNotFoundException;
import com.scan2attend.mapper.DepartmentMapper;
import com.scan2attend.repository.DepartmentRepository;
import com.scan2attend.service.DepartmentService;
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
public class DepartmentServiceImpl implements DepartmentService {

    private final DepartmentRepository departmentRepository;
    private final DepartmentMapper departmentMapper;

    @Override
    @Transactional
    public DepartmentResponse createDepartment(DepartmentRequest request) {
        log.info("Creating department: {}", request.getDepartmentCode());
        if (departmentRepository.findByDepartmentCode(request.getDepartmentCode()).isPresent()) {
            log.warn("Department code already exists: {}", request.getDepartmentCode());
            throw new BadRequestException("Department code already exists");
        }

        Department department = departmentMapper.toEntity(request);
        Department savedDepartment = departmentRepository.save(department);
        log.info("Department created successfully with ID: {}", savedDepartment.getDepartmentId());
        return departmentMapper.toResponse(savedDepartment);
    }

    @Override
    public DepartmentResponse getDepartmentById(Long id) {
        log.info("Fetching department by ID: {}", id);
        Department department = departmentRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Department not found with ID: " + id));
        return departmentMapper.toResponse(department);
    }

    @Override
    public DepartmentResponse getDepartmentByCode(String code) {
        log.info("Fetching department by code: {}", code);
        Department department = departmentRepository.findByDepartmentCode(code)
                .orElseThrow(() -> new ResourceNotFoundException("Department not found with code: " + code));
        return departmentMapper.toResponse(department);
    }

    @Override
    public List<DepartmentResponse> getAllDepartments() {
        log.info("Fetching all departments");
        return departmentRepository.findAll().stream()
                .map(departmentMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    @Transactional
    public DepartmentResponse updateDepartment(Long id, DepartmentRequest request) {
        log.info("Updating department ID: {}", id);
        Department department = departmentRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Department not found with ID: " + id));

        departmentRepository.findByDepartmentCode(request.getDepartmentCode())
                .ifPresent(existing -> {
                    if (!existing.getDepartmentId().equals(id)) {
                        log.warn("Department code already in use: {}", request.getDepartmentCode());
                        throw new BadRequestException("Department code already in use");
                    }
                });

        departmentMapper.updateEntity(request, department);
        Department updatedDepartment = departmentRepository.save(department);
        log.info("Department updated successfully with ID: {}", updatedDepartment.getDepartmentId());
        return departmentMapper.toResponse(updatedDepartment);
    }

    @Override
    @Transactional
    public void deleteDepartment(Long id) {
        log.info("Deleting department ID: {}", id);
        Department department = departmentRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Department not found with ID: " + id));
        departmentRepository.delete(department);
        log.info("Department deleted successfully with ID: {}", id);
    }
}
