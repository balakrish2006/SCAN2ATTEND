package com.scan2attend.service.impl;

import com.scan2attend.dto.request.SectionRequest;
import com.scan2attend.dto.response.SectionResponse;
import com.scan2attend.entity.Course;
import com.scan2attend.entity.Section;
import com.scan2attend.exception.BadRequestException;
import com.scan2attend.exception.ResourceNotFoundException;
import com.scan2attend.mapper.SectionMapper;
import com.scan2attend.repository.CourseRepository;
import com.scan2attend.repository.SectionRepository;
import com.scan2attend.service.SectionService;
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
public class SectionServiceImpl implements SectionService {

    private final SectionRepository sectionRepository;
    private final CourseRepository courseRepository;
    private final SectionMapper sectionMapper;

    @Override
    @Transactional
    public SectionResponse createSection(SectionRequest request) {
        log.info("Creating section: {} for course ID: {}", request.getSectionName(), request.getCourseId());
        Course course = courseRepository.findById(request.getCourseId())
                .orElseThrow(() -> new ResourceNotFoundException("Course not found with ID: " + request.getCourseId()));

        boolean exists = sectionRepository.findAll().stream()
                .anyMatch(s -> s.getCourse().getCourseId().equals(request.getCourseId())
                        && s.getSectionName().equalsIgnoreCase(request.getSectionName()));
        if (exists) {
            log.warn("Section {} already exists for course ID {}", request.getSectionName(), request.getCourseId());
            throw new BadRequestException("Section already exists for this course");
        }

        Section section = sectionMapper.toEntity(request);
        section.setCourse(course);
        Section savedSection = sectionRepository.save(section);
        log.info("Section created successfully with ID: {}", savedSection.getSectionId());
        return sectionMapper.toResponse(savedSection);
    }

    @Override
    public SectionResponse getSectionById(Long id) {
        log.info("Fetching section by ID: {}", id);
        Section section = sectionRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Section not found with ID: " + id));
        return sectionMapper.toResponse(section);
    }

    @Override
    public List<SectionResponse> getAllSections() {
        log.info("Fetching all sections");
        return sectionRepository.findAll().stream()
                .map(sectionMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    @Transactional
    public SectionResponse updateSection(Long id, SectionRequest request) {
        log.info("Updating section ID: {}", id);
        Section section = sectionRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Section not found with ID: " + id));

        Course course = courseRepository.findById(request.getCourseId())
                .orElseThrow(() -> new ResourceNotFoundException("Course not found with ID: " + request.getCourseId()));

        boolean exists = sectionRepository.findAll().stream()
                .anyMatch(s -> !s.getSectionId().equals(id)
                        && s.getCourse().getCourseId().equals(request.getCourseId())
                        && s.getSectionName().equalsIgnoreCase(request.getSectionName()));
        if (exists) {
            log.warn("Section {} already exists for course ID {}", request.getSectionName(), request.getCourseId());
            throw new BadRequestException("Section name already in use for this course");
        }

        sectionMapper.updateEntity(request, section);
        section.setCourse(course);
        Section updatedSection = sectionRepository.save(section);
        log.info("Section updated successfully with ID: {}", updatedSection.getSectionId());
        return sectionMapper.toResponse(updatedSection);
    }

    @Override
    @Transactional
    public void deleteSection(Long id) {
        log.info("Deleting section ID: {}", id);
        Section section = sectionRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Section not found with ID: " + id));
        sectionRepository.delete(section);
        log.info("Section deleted successfully with ID: {}", id);
    }
}
