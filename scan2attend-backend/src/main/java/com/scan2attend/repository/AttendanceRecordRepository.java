package com.scan2attend.repository;

import com.scan2attend.entity.AttendanceRecord;
import com.scan2attend.enums.AttendanceStatus;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import java.util.Optional;
import java.util.List;
import java.time.LocalDateTime;

@Repository
public interface AttendanceRecordRepository extends JpaRepository<AttendanceRecord, Long> {
    long countByAttendanceSessionSessionIdAndStatus(Long sessionId, AttendanceStatus status);
    boolean existsByAttendanceSessionSessionIdAndStudentStudentId(Long sessionId, Long studentId);
    List<AttendanceRecord> findByAttendanceSessionSessionId(Long sessionId);
    Optional<AttendanceRecord> findByAttendanceSessionSessionIdAndStudentStudentId(Long sessionId, Long studentId);
    Page<AttendanceRecord> findByStudentStudentId(Long studentId, Pageable pageable);
    List<AttendanceRecord> findByStudentStudentId(Long studentId);
    long countByStudentStudentIdAndStatus(Long studentId, AttendanceStatus status);
    List<AttendanceRecord> findByStudentStudentIdAndAttendanceTimeBetween(Long studentId, LocalDateTime start, LocalDateTime end);
    List<AttendanceRecord> findByAttendanceSessionSessionIdAndStatus(Long sessionId, AttendanceStatus status);
}
