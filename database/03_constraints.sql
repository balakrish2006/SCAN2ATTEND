-- ============================================================================
-- Project: SCAN2ATTEND - QR-Based Attendance Management System
-- Script: 03_constraints.sql
-- Description: Establishes all Foreign Key relationships across tables using
--              ALTER TABLE statements.
-- Author: Senior Database Architect
-- ============================================================================

USE scan2attend_db;

-- ----------------------------------------------------------------------------
-- Constraints for Table: courses
-- ----------------------------------------------------------------------------
ALTER TABLE courses
    ADD CONSTRAINT fk_courses_department
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
    ON DELETE RESTRICT ON UPDATE CASCADE;

-- ----------------------------------------------------------------------------
-- Constraints for Table: sections
-- ----------------------------------------------------------------------------
ALTER TABLE sections
    ADD CONSTRAINT fk_sections_course
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
    ON DELETE CASCADE ON UPDATE CASCADE;

-- ----------------------------------------------------------------------------
-- Constraints for Table: admin_profiles
-- ----------------------------------------------------------------------------
ALTER TABLE admin_profiles
    ADD CONSTRAINT fk_admins_user
    FOREIGN KEY (user_id) REFERENCES users(user_id)
    ON DELETE CASCADE ON UPDATE CASCADE;

-- ----------------------------------------------------------------------------
-- Constraints for Table: faculty
-- ----------------------------------------------------------------------------
ALTER TABLE faculty
    ADD CONSTRAINT fk_faculty_user
    FOREIGN KEY (user_id) REFERENCES users(user_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
    
    ADD CONSTRAINT fk_faculty_department
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
    ON DELETE RESTRICT ON UPDATE CASCADE;

-- ----------------------------------------------------------------------------
-- Constraints for Table: students
-- ----------------------------------------------------------------------------
ALTER TABLE students
    ADD CONSTRAINT fk_students_user
    FOREIGN KEY (user_id) REFERENCES users(user_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
    
    ADD CONSTRAINT fk_students_course
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
    ON DELETE RESTRICT ON UPDATE CASCADE;

-- ----------------------------------------------------------------------------
-- Constraints for Table: student_semester_enrollments
-- ----------------------------------------------------------------------------
ALTER TABLE student_semester_enrollments
    ADD CONSTRAINT fk_enrollments_student
    FOREIGN KEY (student_id) REFERENCES students(student_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
    
    ADD CONSTRAINT fk_enrollments_academic_year
    FOREIGN KEY (academic_year_id) REFERENCES academic_years(academic_year_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
    
    ADD CONSTRAINT fk_enrollments_semester
    FOREIGN KEY (semester_id) REFERENCES semesters(semester_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
    
    ADD CONSTRAINT fk_enrollments_section
    FOREIGN KEY (section_id) REFERENCES sections(section_id)
    ON DELETE RESTRICT ON UPDATE CASCADE;

-- ----------------------------------------------------------------------------
-- Constraints for Table: subjects
-- ----------------------------------------------------------------------------
ALTER TABLE subjects
    ADD CONSTRAINT fk_subjects_course
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
    
    ADD CONSTRAINT fk_subjects_semester
    FOREIGN KEY (semester_id) REFERENCES semesters(semester_id)
    ON DELETE RESTRICT ON UPDATE CASCADE;

-- ----------------------------------------------------------------------------
-- Constraints for Table: subject_allocations
-- ----------------------------------------------------------------------------
ALTER TABLE subject_allocations
    ADD CONSTRAINT fk_allocations_subject
    FOREIGN KEY (subject_id) REFERENCES subjects(subject_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
    
    ADD CONSTRAINT fk_allocations_faculty
    FOREIGN KEY (faculty_id) REFERENCES faculty(faculty_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
    
    ADD CONSTRAINT fk_allocations_academic_year
    FOREIGN KEY (academic_year_id) REFERENCES academic_years(academic_year_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
    
    ADD CONSTRAINT fk_allocations_section
    FOREIGN KEY (section_id) REFERENCES sections(section_id)
    ON DELETE RESTRICT ON UPDATE CASCADE;

-- ----------------------------------------------------------------------------
-- Constraints for Table: attendance_sessions
-- ----------------------------------------------------------------------------
ALTER TABLE attendance_sessions
    ADD CONSTRAINT fk_sessions_allocation
    FOREIGN KEY (allocation_id) REFERENCES subject_allocations(allocation_id)
    ON DELETE RESTRICT ON UPDATE CASCADE;

-- ----------------------------------------------------------------------------
-- Constraints for Table: attendance_records
-- ----------------------------------------------------------------------------
ALTER TABLE attendance_records
    ADD CONSTRAINT fk_attendance_session
    FOREIGN KEY (session_id) REFERENCES attendance_sessions(session_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
    
    ADD CONSTRAINT fk_attendance_student
    FOREIGN KEY (student_id) REFERENCES students(student_id)
    ON DELETE CASCADE ON UPDATE CASCADE;
