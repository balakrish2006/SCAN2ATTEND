-- ============================================================================
-- Project: SCAN2ATTEND - QR-Based Attendance Management System
-- Script: 02_tables.sql
-- Description: Creates all base tables with Primary Keys, Unique Constraints,
--              Check Constraints, and Default values. Excludes Foreign Keys.
-- Engine: InnoDB
-- Charset: utf8mb4 / utf8mb4_unicode_ci
-- Author: Senior Database Architect
-- ============================================================================

USE scan2attend_db;

-- ----------------------------------------------------------------------------
-- Table: users
-- Purpose: Stores common login credentials, system roles, and profile info
--          for Admins, Faculty, and Students.
-- ----------------------------------------------------------------------------
CREATE TABLE users (
    user_id BIGINT UNSIGNED AUTO_INCREMENT,
    email VARCHAR(100) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role ENUM('ADMIN', 'FACULTY', 'STUDENT') NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) DEFAULT NULL,
    phone_number VARCHAR(15) DEFAULT NULL,
    profile_photo_url VARCHAR(255) DEFAULT NULL,
    status BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    PRIMARY KEY (user_id),
    CONSTRAINT uq_users_email UNIQUE (email),
    CONSTRAINT uq_users_phone UNIQUE (phone_number),
    -- Basic validation for email structure
    CONSTRAINT chk_users_email_format CHECK (email LIKE '%@%.%')
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- Table: departments
-- Purpose: Master table to store college departments (e.g., Computer Science).
-- ----------------------------------------------------------------------------
CREATE TABLE departments (
    department_id BIGINT UNSIGNED AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL,
    department_code VARCHAR(20) NOT NULL,
    
    PRIMARY KEY (department_id),
    CONSTRAINT uq_departments_name UNIQUE (department_name),
    CONSTRAINT uq_departments_code UNIQUE (department_code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- Table: courses
-- Purpose: Master table to store courses/programs (e.g., B.Tech, MCA).
-- ----------------------------------------------------------------------------
CREATE TABLE courses (
    course_id BIGINT UNSIGNED AUTO_INCREMENT,
    department_id BIGINT UNSIGNED NOT NULL,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) NOT NULL,
    duration_semesters INT UNSIGNED NOT NULL,
    
    PRIMARY KEY (course_id),
    CONSTRAINT uq_courses_code UNIQUE (course_code),
    -- Course duration must be realistic (e.g., 1 to 12 semesters)
    CONSTRAINT chk_courses_duration CHECK (duration_semesters > 0 AND duration_semesters <= 12)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- Table: sections
-- Purpose: Master table to store class sections linked to courses.
-- ----------------------------------------------------------------------------
CREATE TABLE sections (
    section_id BIGINT UNSIGNED AUTO_INCREMENT,
    course_id BIGINT UNSIGNED NOT NULL,
    section_name VARCHAR(10) NOT NULL,
    
    PRIMARY KEY (section_id),
    -- Section name must be unique within the same course (e.g., CSE Section A)
    CONSTRAINT uq_sections_course_section UNIQUE (course_id, section_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- Table: semesters
-- Purpose: Master table to store academic semesters (e.g., 1, 2, 3...).
-- ----------------------------------------------------------------------------
CREATE TABLE semesters (
    semester_id BIGINT UNSIGNED AUTO_INCREMENT,
    semester_number INT UNSIGNED NOT NULL,
    semester_label VARCHAR(20) NOT NULL,
    
    PRIMARY KEY (semester_id),
    CONSTRAINT uq_semesters_number UNIQUE (semester_number),
    -- Semester numbers should be reasonable (e.g., 1 to 12)
    CONSTRAINT chk_semesters_number CHECK (semester_number >= 1 AND semester_number <= 12)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- Table: academic_years
-- Purpose: Master table to store academic years and identify the current term.
-- ----------------------------------------------------------------------------
CREATE TABLE academic_years (
    academic_year_id BIGINT UNSIGNED AUTO_INCREMENT,
    start_year INT UNSIGNED NOT NULL,
    end_year INT UNSIGNED NOT NULL,
    label VARCHAR(20) NOT NULL,
    is_current BOOLEAN DEFAULT FALSE,
    
    PRIMARY KEY (academic_year_id),
    CONSTRAINT uq_academic_years_label UNIQUE (label),
    CONSTRAINT uq_academic_years_years UNIQUE (start_year, end_year),
    -- Ensure the academic year spans exactly 1 year (e.g., 2026 to 2027)
    CONSTRAINT chk_academic_years_range CHECK (end_year = start_year + 1)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- Table: admin_profiles
-- Purpose: Stores administrator-specific info, mapped 1-to-1 with users.
-- ----------------------------------------------------------------------------
CREATE TABLE admin_profiles (
    admin_id BIGINT UNSIGNED AUTO_INCREMENT,
    user_id BIGINT UNSIGNED NOT NULL,
    employee_id VARCHAR(30) NOT NULL,
    
    PRIMARY KEY (admin_id),
    CONSTRAINT uq_admin_profiles_user UNIQUE (user_id),
    CONSTRAINT uq_admin_profiles_employee UNIQUE (employee_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- Table: faculty
-- Purpose: Stores faculty-specific info, mapped 1-to-1 with users.
-- ----------------------------------------------------------------------------
CREATE TABLE faculty (
    faculty_id BIGINT UNSIGNED AUTO_INCREMENT,
    user_id BIGINT UNSIGNED NOT NULL,
    employee_id VARCHAR(30) NOT NULL,
    department_id BIGINT UNSIGNED NOT NULL,
    designation VARCHAR(50) DEFAULT NULL,
    
    PRIMARY KEY (faculty_id),
    CONSTRAINT uq_faculty_user UNIQUE (user_id),
    CONSTRAINT uq_faculty_employee UNIQUE (employee_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- Table: students
-- Purpose: Stores student-specific static info, mapped 1-to-1 with users.
-- ----------------------------------------------------------------------------
CREATE TABLE students (
    student_id BIGINT UNSIGNED AUTO_INCREMENT,
    user_id BIGINT UNSIGNED NOT NULL,
    register_number VARCHAR(30) NOT NULL,
    course_id BIGINT UNSIGNED NOT NULL,
    
    PRIMARY KEY (student_id),
    CONSTRAINT uq_students_user UNIQUE (user_id),
    CONSTRAINT uq_students_register UNIQUE (register_number)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- Table: student_semester_enrollments
-- Purpose: Tracks historical student registrations per semester, section,
--          and academic year. Protects history upon promotions.
-- ----------------------------------------------------------------------------
CREATE TABLE student_semester_enrollments (
    enrollment_id BIGINT UNSIGNED AUTO_INCREMENT,
    student_id BIGINT UNSIGNED NOT NULL,
    academic_year_id BIGINT UNSIGNED NOT NULL,
    semester_id BIGINT UNSIGNED NOT NULL,
    section_id BIGINT UNSIGNED NOT NULL,
    enrollment_status ENUM('ACTIVE', 'PROMOTED', 'DETAINED', 'COMPLETED') DEFAULT 'ACTIVE',
    
    PRIMARY KEY (enrollment_id),
    -- Prevent duplicate registrations for the same semester and academic year
    CONSTRAINT uq_enrollments_student_term UNIQUE (student_id, academic_year_id, semester_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- Table: subjects
-- Purpose: Stores syllabus master details for academic subjects.
-- ----------------------------------------------------------------------------
CREATE TABLE subjects (
    subject_id BIGINT UNSIGNED AUTO_INCREMENT,
    course_id BIGINT UNSIGNED NOT NULL,
    subject_name VARCHAR(100) NOT NULL,
    subject_code VARCHAR(20) NOT NULL,
    semester_id BIGINT UNSIGNED NOT NULL,
    
    PRIMARY KEY (subject_id),
    CONSTRAINT uq_subjects_code UNIQUE (subject_code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- Table: subject_allocations
-- Purpose: Bridges subjects to faculty members for specific terms and sections.
-- ----------------------------------------------------------------------------
CREATE TABLE subject_allocations (
    allocation_id BIGINT UNSIGNED AUTO_INCREMENT,
    subject_id BIGINT UNSIGNED NOT NULL,
    faculty_id BIGINT UNSIGNED NOT NULL,
    academic_year_id BIGINT UNSIGNED NOT NULL,
    section_id BIGINT UNSIGNED NOT NULL,
    
    PRIMARY KEY (allocation_id),
    -- Ensures a single faculty teaches a subject to a section in a given year
    CONSTRAINT uq_allocations_subject_term_section UNIQUE (subject_id, academic_year_id, section_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- Table: attendance_sessions
-- Purpose: Stores details of individual QR code attendance sessions.
-- ----------------------------------------------------------------------------
CREATE TABLE attendance_sessions (
    session_id BIGINT UNSIGNED AUTO_INCREMENT,
    allocation_id BIGINT UNSIGNED NOT NULL,
    session_date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    qr_token VARCHAR(255) NOT NULL,
    expiry_time DATETIME NOT NULL,
    status ENUM('OPEN', 'CLOSED') DEFAULT 'OPEN',
    
    PRIMARY KEY (session_id),
    CONSTRAINT uq_sessions_token UNIQUE (qr_token),
    -- Verify start time is before end time
    CONSTRAINT chk_sessions_time_order CHECK (end_time > start_time),
    -- Verify expiry time is not prior to the session start
    CONSTRAINT chk_sessions_expiry CHECK (expiry_time >= CAST(CONCAT(session_date, ' ', start_time) AS DATETIME))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- Table: attendance_records
-- Purpose: Records attendance data scanned by students for a session.
-- ----------------------------------------------------------------------------
CREATE TABLE attendance_records (
    attendance_id BIGINT UNSIGNED AUTO_INCREMENT,
    session_id BIGINT UNSIGNED NOT NULL,
    student_id BIGINT UNSIGNED NOT NULL,
    attendance_time DATETIME NOT NULL,
    status ENUM('PRESENT', 'ABSENT', 'EXCUSED') DEFAULT 'PRESENT',
    
    PRIMARY KEY (attendance_id),
    -- A student can only have one attendance mark for a specific session
    CONSTRAINT uq_attendance_session_student UNIQUE (session_id, student_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
