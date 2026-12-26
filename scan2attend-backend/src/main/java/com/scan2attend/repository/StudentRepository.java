package com.scan2attend.repository;

import com.scan2attend.entity.Student;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.Optional;
import java.util.List;

@Repository
public interface StudentRepository extends JpaRepository<Student, Long> {
    
    @Override
    @Query("SELECT s FROM Student s JOIN s.course c")
    List<Student> findAll();

    Optional<Student> findByRegisterNumber(String registerNumber);
    Optional<Student> findByUserUserId(Long userId);
    boolean existsByRegisterNumber(String registerNumber);
}
