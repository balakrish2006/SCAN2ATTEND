package com.scan2attend.repository;

import com.scan2attend.entity.Course;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.Optional;
import java.util.List;

@Repository
public interface CourseRepository extends JpaRepository<Course, Long> {
    
    @Override
    @Query("SELECT c FROM Course c JOIN c.department d")
    List<Course> findAll();

    Optional<Course> findByCourseCode(String courseCode);
}
