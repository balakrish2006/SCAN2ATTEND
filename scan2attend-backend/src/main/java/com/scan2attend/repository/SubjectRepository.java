package com.scan2attend.repository;

import com.scan2attend.entity.Subject;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.Optional;
import java.util.List;

@Repository
public interface SubjectRepository extends JpaRepository<Subject, Long> {
    
    @Override
    @Query("SELECT s FROM Subject s JOIN s.course c JOIN s.semester sem")
    List<Subject> findAll();

    Optional<Subject> findBySubjectCode(String subjectCode);
}
