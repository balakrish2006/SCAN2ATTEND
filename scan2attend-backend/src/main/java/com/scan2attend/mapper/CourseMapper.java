package com.scan2attend.mapper;

import com.scan2attend.dto.request.CourseRequest;
import com.scan2attend.dto.response.CourseResponse;
import com.scan2attend.entity.Course;
import org.springframework.stereotype.Component;

@Component
public class CourseMapper {

    public CourseResponse toResponse(Course course) {
        if (course == null) return null;
        return CourseResponse.builder()
                .courseId(course.getCourseId())
                .courseName(course.getCourseName())
                .courseCode(course.getCourseCode())
                .durationSemesters(course.getDurationSemesters())
                .departmentId(course.getDepartment() != null ? course.getDepartment().getDepartmentId() : null)
                .departmentName(course.getDepartment() != null ? course.getDepartment().getDepartmentName() : null)
                .build();
    }

    public Course toEntity(CourseRequest request) {
        if (request == null) return null;
        return Course.builder()
                .courseName(request.getCourseName())
                .courseCode(request.getCourseCode())
                .durationSemesters(request.getDurationSemesters())
                .build();
    }

    public void updateEntity(CourseRequest request, Course course) {
        if (request == null || course == null) return;
        course.setCourseName(request.getCourseName());
        course.setCourseCode(request.getCourseCode());
        course.setDurationSemesters(request.getDurationSemesters());
    }
}
