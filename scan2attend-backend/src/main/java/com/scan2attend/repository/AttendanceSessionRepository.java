package com.scan2attend.repository;

import com.scan2attend.entity.AttendanceSession;
import com.scan2attend.enums.SessionStatus;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Optional;
import java.util.List;
import java.time.LocalDate;
import java.time.LocalDateTime;

@Repository
public interface AttendanceSessionRepository extends JpaRepository<AttendanceSession, Long> {
    
    @Override
    @Query("SELECT s FROM AttendanceSession s JOIN s.subjectAllocation sa")
    List<AttendanceSession> findAll();

    @Query("SELECT s FROM AttendanceSession s JOIN s.subjectAllocation sa WHERE s.qrToken = :qrToken")
    Optional<AttendanceSession> findByQrToken(@Param("qrToken") String qrToken);

    List<AttendanceSession> findBySubjectAllocationFacultyFacultyId(Long facultyId);

    @Query("SELECT s FROM AttendanceSession s JOIN s.subjectAllocation sa WHERE sa.faculty.facultyId = :facultyId AND s.status = :status AND s.expiryTime > :expiryTime")
    Optional<AttendanceSession> findBySubjectAllocationFacultyFacultyIdAndStatusAndExpiryTimeAfter(
            @Param("facultyId") Long facultyId, 
            @Param("status") SessionStatus status, 
            @Param("expiryTime") LocalDateTime expiryTime
    );

    List<AttendanceSession> findBySubjectAllocationAllocationId(Long allocationId);
    boolean existsBySubjectAllocationAllocationId(Long allocationId);
    List<AttendanceSession> findBySubjectAllocationAcademicYearAcademicYearId(Long academicYearId);
    List<AttendanceSession> findBySubjectAllocationFacultyFacultyIdAndSessionDate(Long facultyId, LocalDate sessionDate);

    @Query("SELECT s FROM AttendanceSession s JOIN s.subjectAllocation sa WHERE s.status = :status AND s.expiryTime > :expiryTime")
    List<AttendanceSession> findByStatusAndExpiryTimeAfter(@Param("status") SessionStatus status, @Param("expiryTime") LocalDateTime expiryTime);
}
