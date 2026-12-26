package com.scan2attend.repository;

import com.scan2attend.entity.Faculty;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.Optional;
import java.util.List;

@Repository
public interface FacultyRepository extends JpaRepository<Faculty, Long> {
    
    @Override
    @Query("SELECT f FROM Faculty f JOIN f.department d")
    List<Faculty> findAll();

    Optional<Faculty> findByUserUserId(Long userId);
    boolean existsByEmployeeId(String employeeId);
    Optional<Faculty> findByEmployeeId(String employeeId);
}
