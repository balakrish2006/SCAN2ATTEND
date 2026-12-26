package com.scan2attend.service.impl;

import com.scan2attend.dto.request.CourseRequest;
import com.scan2attend.dto.response.CourseResponse;
import com.scan2attend.entity.Course;
import com.scan2attend.entity.Department;
import com.scan2attend.exception.BadRequestException;
import com.scan2attend.exception.ResourceNotFoundException;
import com.scan2attend.mapper.CourseMapper;
import com.scan2attend.repository.CourseRepository;
import com.scan2attend.repository.DepartmentRepository;
import com.scan2attend.service.CourseService;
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
public class CourseServiceImpl implements CourseService {

    private final CourseRepository courseRepository;
    private final DepartmentRepository departmentRepository;
    private final CourseMapper courseMapper;

    @Override
    @Transactional
    public CourseResponse createCourse(CourseRequest request) {
        log.info("Creating course: {}", request.getCourseCode());
        if (courseRepository.findByCourseCode(request.getCourseCode()).isPresent()) {
            log.warn("Course code already exists: {}", request.getCourseCode());
            throw new BadRequestException("Course code already exists");
        }

        Department department = departmentRepository.findById(request.getDepartmentId())
                .orElseThrow(() -> new ResourceNotFoundException("Department not found with ID: " + request.getDepartmentId()));

        Course course = courseMapper.toEntity(request);
        course.setDepartment(department);
        Course savedCourse = courseRepository.save(course);
        log.info("Course created successfully with ID: {}", savedCourse.getCourseId());
        return courseMapper.toResponse(savedCourse);
    }

    @Override
    public CourseResponse getCourseById(Long id) {
        log.info("Fetching course by ID: {}", id);
        Course course = courseRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Course not found with ID: " + id));
        return courseMapper.toResponse(course);
    }

    @Override
    public CourseResponse getCourseByCode(String code) {
        log.info("Fetching course by code: {}", code);
        Course course = courseRepository.findByCourseCode(code)
                .orElseThrow(() -> new ResourceNotFoundException("Course not found with code: " + code));
        return courseMapper.toResponse(course);
    }

    @Override
    public List<CourseResponse> getAllCourses() {
        log.info("Fetching all courses");
        return courseRepository.findAll().stream()
                .map(courseMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    @Transactional
    public CourseResponse updateCourse(Long id, CourseRequest request) {
        log.info("Updating course ID: {}", id);
        Course course = courseRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Course not found with ID: " + id));

        courseRepository.findByCourseCode(request.getCourseCode())
                .ifPresent(existing -> {
                    if (!existing.getCourseId().equals(id)) {
                        log.warn("Course code already in use: {}", request.getCourseCode());
                        throw new BadRequestException("Course code already in use");
                    }
                });

        Department department = departmentRepository.findById(request.getDepartmentId())
                .orElseThrow(() -> new ResourceNotFoundException("Department not found with ID: " + request.getDepartmentId()));

        courseMapper.updateEntity(request, course);
        course.setDepartment(department);
        Course updatedCourse = courseRepository.save(course);
        log.info("Course updated successfully with ID: {}", updatedCourse.getCourseId());
        return courseMapper.toResponse(updatedCourse);
    }

    @Override
    @Transactional
    public void deleteCourse(Long id) {
        log.info("Deleting course ID: {}", id);
        Course course = courseRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Course not found with ID: " + id));
        courseRepository.delete(course);
        log.info("Course deleted successfully with ID: {}", id);
    }
}
