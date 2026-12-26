package com.scan2attend.service.impl;

import com.scan2attend.dto.request.AcademicYearRequest;
import com.scan2attend.dto.response.AcademicYearResponse;
import com.scan2attend.entity.AcademicYear;
import com.scan2attend.exception.BadRequestException;
import com.scan2attend.exception.ResourceNotFoundException;
import com.scan2attend.mapper.AcademicYearMapper;
import com.scan2attend.repository.AcademicYearRepository;
import com.scan2attend.service.AcademicYearService;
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
public class AcademicYearServiceImpl implements AcademicYearService {

    private final AcademicYearRepository academicYearRepository;
    private final AcademicYearMapper academicYearMapper;

    @Override
    @Transactional
    public AcademicYearResponse createAcademicYear(AcademicYearRequest request) {
        log.info("Creating academic year with label: {}", request.getLabel());
        if (request.getEndYear() != request.getStartYear() + 1) {
            log.warn("Invalid academic year range: {} to {}", request.getStartYear(), request.getEndYear());
            throw new BadRequestException("End year must be start year + 1");
        }

        boolean labelExists = academicYearRepository.findAll().stream()
                .anyMatch(a -> a.getLabel().equalsIgnoreCase(request.getLabel()));
        if (labelExists) {
            log.warn("Academic year label already exists: {}", request.getLabel());
            throw new BadRequestException("Academic year label already exists");
        }

        boolean yearsExist = academicYearRepository.findAll().stream()
                .anyMatch(a -> a.getStartYear().equals(request.getStartYear()) && a.getEndYear().equals(request.getEndYear()));
        if (yearsExist) {
            log.warn("Academic year with years {} - {} already exists", request.getStartYear(), request.getEndYear());
            throw new BadRequestException("Academic year with specified years already exists");
        }

        AcademicYear academicYear = academicYearMapper.toEntity(request);
        
        // If this year is set as current, mark others as false
        if (Boolean.TRUE.equals(request.getIsCurrent())) {
            resetCurrentStatus();
        }

        AcademicYear savedAcademicYear = academicYearRepository.save(academicYear);
        log.info("Academic year created successfully with ID: {}", savedAcademicYear.getAcademicYearId());
        return academicYearMapper.toResponse(savedAcademicYear);
    }

    @Override
    public AcademicYearResponse getAcademicYearById(Long id) {
        log.info("Fetching academic year by ID: {}", id);
        AcademicYear academicYear = academicYearRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Academic year not found with ID: " + id));
        return academicYearMapper.toResponse(academicYear);
    }

    @Override
    public List<AcademicYearResponse> getAllAcademicYears() {
        log.info("Fetching all academic years");
        return academicYearRepository.findAll().stream()
                .map(academicYearMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    @Transactional
    public AcademicYearResponse updateAcademicYear(Long id, AcademicYearRequest request) {
        log.info("Updating academic year ID: {}", id);
        AcademicYear academicYear = academicYearRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Academic year not found with ID: " + id));

        if (request.getEndYear() != request.getStartYear() + 1) {
            log.warn("Invalid academic year range: {} to {}", request.getStartYear(), request.getEndYear());
            throw new BadRequestException("End year must be start year + 1");
        }

        boolean labelExists = academicYearRepository.findAll().stream()
                .anyMatch(a -> !a.getAcademicYearId().equals(id) && a.getLabel().equalsIgnoreCase(request.getLabel()));
        if (labelExists) {
            log.warn("Academic year label already exists: {}", request.getLabel());
            throw new BadRequestException("Academic year label already exists");
        }

        boolean yearsExist = academicYearRepository.findAll().stream()
                .anyMatch(a -> !a.getAcademicYearId().equals(id)
                        && a.getStartYear().equals(request.getStartYear())
                        && a.getEndYear().equals(request.getEndYear()));
        if (yearsExist) {
            log.warn("Academic year with years {} - {} already exists", request.getStartYear(), request.getEndYear());
            throw new BadRequestException("Academic year with specified years already exists");
        }

        academicYearMapper.updateEntity(request, academicYear);

        if (Boolean.TRUE.equals(request.getIsCurrent())) {
            resetCurrentStatus();
            academicYear.setIsCurrent(true);
        }

        AcademicYear updatedAcademicYear = academicYearRepository.save(academicYear);
        log.info("Academic year updated successfully with ID: {}", updatedAcademicYear.getAcademicYearId());
        return academicYearMapper.toResponse(updatedAcademicYear);
    }

    @Override
    @Transactional
    public void deleteAcademicYear(Long id) {
        log.info("Deleting academic year ID: {}", id);
        AcademicYear academicYear = academicYearRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Academic year not found with ID: " + id));
        academicYearRepository.delete(academicYear);
        log.info("Academic year deleted successfully with ID: {}", id);
    }

    private void resetCurrentStatus() {
        List<AcademicYear> list = academicYearRepository.findAll();
        for (AcademicYear ay : list) {
            if (Boolean.TRUE.equals(ay.getIsCurrent())) {
                ay.setIsCurrent(false);
                academicYearRepository.save(ay);
            }
        }
    }
}
