package com.scan2attend.service;

import com.scan2attend.dto.request.CourseRequest;
import com.scan2attend.dto.response.CourseResponse;

import java.util.List;

public interface CourseService {
    CourseResponse createCourse(CourseRequest request);
    CourseResponse getCourseById(Long id);
    CourseResponse getCourseByCode(String code);
    List<CourseResponse> getAllCourses();
    CourseResponse updateCourse(Long id, CourseRequest request);
    void deleteCourse(Long id);
}
