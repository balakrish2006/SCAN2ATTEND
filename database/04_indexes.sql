-- ============================================================================
-- Project: SCAN2ATTEND - QR-Based Attendance Management System
-- Script: 04_indexes.sql
-- Description: Creates performance optimization indexes for common searches,
--              joins, and report queries.
-- Author: Senior Database Architect
-- ============================================================================

USE scan2attend_db;

-- ----------------------------------------------------------------------------
-- Indexes for student_semester_enrollments
-- Purpose: Speeds up checking a student's active status and finding historical
--          enrollment records.
-- ----------------------------------------------------------------------------
CREATE INDEX idx_enrollments_student_status 
    ON student_semester_enrollments (student_id, enrollment_status);

-- ----------------------------------------------------------------------------
-- Indexes for attendance_sessions
-- Purpose: Speeds up dashboard queries for faculty (listing sessions conducted)
--          and queries checking active/expired sessions.
-- ----------------------------------------------------------------------------
CREATE INDEX idx_sessions_allocation_date 
    ON attendance_sessions (allocation_id, session_date);

CREATE INDEX idx_sessions_qr_token 
    ON attendance_sessions (qr_token);

-- ----------------------------------------------------------------------------
-- Indexes for attendance_records
-- Purpose: Optimizes report calculation (presence ratios) and student dashboards.
-- ----------------------------------------------------------------------------
CREATE INDEX idx_records_session_status 
    ON attendance_records (session_id, status);

CREATE INDEX idx_records_student 
    ON attendance_records (student_id);

-- ----------------------------------------------------------------------------
-- Foreign Key Columns (Not automatically indexed in some setups or for composite lookups)
-- Purpose: Optimizes joining master tables during academic searches.
-- ----------------------------------------------------------------------------
CREATE INDEX idx_students_course 
    ON students (course_id);

CREATE INDEX idx_faculty_department 
    ON faculty (department_id);

CREATE INDEX idx_subjects_course_semester 
    ON subjects (course_id, semester_id);

CREATE INDEX idx_sections_course 
    ON sections (course_id);
