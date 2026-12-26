-- ============================================================================
-- Project: SCAN2ATTEND - QR-Based Attendance Management System
-- Script: 05_sample_data.sql
-- Description: Inserts realistic sample data for demo and validation.
--              Includes 1 Admin, 3 Depts, 3 Courses, 6 Sections, 2 Academic Years,
--              8 Semesters, 5 Faculty, 20 Students, 6 Subjects, allocations,
--              sessions, and attendance logs.
-- Password Hash: All users share BCrypt hash for 'password'
-- Author: Senior Database Architect
-- ============================================================================

USE scan2attend_db;

-- Disable checks during data load to allow insertion order flexibility
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE attendance_records;
TRUNCATE TABLE attendance_sessions;
TRUNCATE TABLE subject_allocations;
TRUNCATE TABLE subjects;
TRUNCATE TABLE student_semester_enrollments;
TRUNCATE TABLE students;
TRUNCATE TABLE faculty;
TRUNCATE TABLE admin_profiles;
TRUNCATE TABLE academic_years;
TRUNCATE TABLE semesters;
TRUNCATE TABLE sections;
TRUNCATE TABLE courses;
TRUNCATE TABLE departments;
TRUNCATE TABLE users;
SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================================
-- 1. Insert Academic Years & Semesters
-- ============================================================================
INSERT INTO academic_years (academic_year_id, start_year, end_year, label, is_current) VALUES
(1, 2025, 2026, '2025-2026', FALSE),
(2, 2026, 2027, '2026-2027', TRUE);

INSERT INTO semesters (semester_id, semester_number, semester_label) VALUES
(1, 1, 'Semester 1'),
(2, 2, 'Semester 2'),
(3, 3, 'Semester 3'),
(4, 4, 'Semester 4'),
(5, 5, 'Semester 5'),
(6, 6, 'Semester 6'),
(7, 7, 'Semester 7'),
(8, 8, 'Semester 8');

-- ============================================================================
-- 2. Insert Departments
-- ============================================================================
INSERT INTO departments (department_id, department_name, department_code) VALUES
(1, 'Computer Science & Engineering', 'CSE'),
(2, 'Electronics & Communication Engineering', 'ECE'),
(3, 'Information Technology', 'IT');

-- ============================================================================
-- 3. Insert Courses
-- ============================================================================
INSERT INTO courses (course_id, department_id, course_name, course_code, duration_semesters) VALUES
(1, 1, 'Bachelor of Technology in Computer Science', 'BTECH-CSE', 8),
(2, 2, 'Bachelor of Technology in Electronics', 'BTECH-ECE', 8),
(3, 3, 'Master of Technology in Information Technology', 'MTECH-IT', 4);

-- ============================================================================
-- 4. Insert Sections (2 per Course)
-- ============================================================================
INSERT INTO sections (section_id, course_id, section_name) VALUES
-- CSE Sections
(1, 1, 'A'),
(2, 1, 'B'),
-- ECE Sections
(3, 2, 'A'),
(4, 2, 'B'),
-- IT Sections
(5, 3, 'A'),
(6, 3, 'B');

-- ============================================================================
-- 5. Insert Users (1 Admin, 5 Faculty, 20 Students = 26 Users)
-- Password for all: 'password' (BCrypt hash)
-- ============================================================================
INSERT INTO users (user_id, email, password_hash, role, first_name, last_name, phone_number, status) VALUES
-- Administrator (User ID: 1)
(1, 'admin@college.edu', '$2a$10$8.t9MihT.1G/.x.XvLwBfOa7V6wTaehLg4dpx3C/V78oBtyj9xW7K', 'ADMIN', 'John', 'Doe', '9998887771', TRUE),

-- Faculty Members (User IDs: 2 to 6)
(2, 'faculty1_cse@college.edu', '$2a$10$8.t9MihT.1G/.x.XvLwBfOa7V6wTaehLg4dpx3C/V78oBtyj9xW7K', 'FACULTY', 'Alan', 'Turing', '9998887772', TRUE),
(3, 'faculty2_cse@college.edu', '$2a$10$8.t9MihT.1G/.x.XvLwBfOa7V6wTaehLg4dpx3C/V78oBtyj9xW7K', 'FACULTY', 'Grace', 'Hopper', '9998887773', TRUE),
(4, 'faculty3_ece@college.edu', '$2a$10$8.t9MihT.1G/.x.XvLwBfOa7V6wTaehLg4dpx3C/V78oBtyj9xW7K', 'FACULTY', 'Nikola', 'Tesla', '9998887774', TRUE),
(5, 'faculty4_ece@college.edu', '$2a$10$8.t9MihT.1G/.x.XvLwBfOa7V6wTaehLg4dpx3C/V78oBtyj9xW7K', 'FACULTY', 'Marie', 'Curie', '9998887775', TRUE),
(6, 'faculty5_it@college.edu', '$2a$10$8.t9MihT.1G/.x.XvLwBfOa7V6wTaehLg4dpx3C/V78oBtyj9xW7K', 'FACULTY', 'Tim', 'Berners-Lee', '9998887776', TRUE),

-- Students (User IDs: 7 to 26)
-- CSE Students (7 - 14)
(7, 'student01_cse@college.edu', '$2a$10$8.t9MihT.1G/.x.XvLwBfOa7V6wTaehLg4dpx3C/V78oBtyj9xW7K', 'STUDENT', 'Alice', 'Smith', '9998887701', TRUE),
(8, 'student02_cse@college.edu', '$2a$10$8.t9MihT.1G/.x.XvLwBfOa7V6wTaehLg4dpx3C/V78oBtyj9xW7K', 'STUDENT', 'Bob', 'Jones', '9998887702', TRUE),
(9, 'student03_cse@college.edu', '$2a$10$8.t9MihT.1G/.x.XvLwBfOa7V6wTaehLg4dpx3C/V78oBtyj9xW7K', 'STUDENT', 'Charlie', 'Brown', '9998887703', TRUE),
(10, 'student04_cse@college.edu', '$2a$10$8.t9MihT.1G/.x.XvLwBfOa7V6wTaehLg4dpx3C/V78oBtyj9xW7K', 'STUDENT', 'David', 'Miller', '9998887704', TRUE),
(11, 'student05_cse@college.edu', '$2a$10$8.t9MihT.1G/.x.XvLwBfOa7V6wTaehLg4dpx3C/V78oBtyj9xW7K', 'STUDENT', 'Emma', 'Wilson', '9998887705', TRUE),
(12, 'student06_cse@college.edu', '$2a$10$8.t9MihT.1G/.x.XvLwBfOa7V6wTaehLg4dpx3C/V78oBtyj9xW7K', 'STUDENT', 'Frank', 'Thomas', '9998887706', TRUE),
(13, 'student07_cse@college.edu', '$2a$10$8.t9MihT.1G/.x.XvLwBfOa7V6wTaehLg4dpx3C/V78oBtyj9xW7K', 'STUDENT', 'George', 'Taylor', '9998887707', TRUE),
(14, 'student08_cse@college.edu', '$2a$10$8.t9MihT.1G/.x.XvLwBfOa7V6wTaehLg4dpx3C/V78oBtyj9xW7K', 'STUDENT', 'Hannah', 'Anderson', '9998887708', TRUE),
-- ECE Students (15 - 20)
(15, 'student09_ece@college.edu', '$2a$10$8.t9MihT.1G/.x.XvLwBfOa7V6wTaehLg4dpx3C/V78oBtyj9xW7K', 'STUDENT', 'Ian', 'Clark', '9998887709', TRUE),
(16, 'student10_ece@college.edu', '$2a$10$8.t9MihT.1G/.x.XvLwBfOa7V6wTaehLg4dpx3C/V78oBtyj9xW7K', 'STUDENT', 'Julia', 'Lewis', '9998887710', TRUE),
(17, 'student11_ece@college.edu', '$2a$10$8.t9MihT.1G/.x.XvLwBfOa7V6wTaehLg4dpx3C/V78oBtyj9xW7K', 'STUDENT', 'Kevin', 'Walker', '9998887711', TRUE),
(18, 'student12_ece@college.edu', '$2a$10$8.t9MihT.1G/.x.XvLwBfOa7V6wTaehLg4dpx3C/V78oBtyj9xW7K', 'STUDENT', 'Laura', 'Hall', '9998887712', TRUE),
(19, 'student13_ece@college.edu', '$2a$10$8.t9MihT.1G/.x.XvLwBfOa7V6wTaehLg4dpx3C/V78oBtyj9xW7K', 'STUDENT', 'Michael', 'Young', '9998887713', TRUE),
(20, 'student14_ece@college.edu', '$2a$10$8.t9MihT.1G/.x.XvLwBfOa7V6wTaehLg4dpx3C/V78oBtyj9xW7K', 'STUDENT', 'Nancy', 'King', '9998887714', TRUE),
-- IT Students (21 - 26)
(21, 'student15_it@college.edu', '$2a$10$8.t9MihT.1G/.x.XvLwBfOa7V6wTaehLg4dpx3C/V78oBtyj9xW7K', 'STUDENT', 'Oscar', 'Wright', '9998887715', TRUE),
(22, 'student16_it@college.edu', '$2a$10$8.t9MihT.1G/.x.XvLwBfOa7V6wTaehLg4dpx3C/V78oBtyj9xW7K', 'STUDENT', 'Paula', 'Lopez', '9998887716', TRUE),
(23, 'student17_it@college.edu', '$2a$10$8.t9MihT.1G/.x.XvLwBfOa7V6wTaehLg4dpx3C/V78oBtyj9xW7K', 'STUDENT', 'Quinn', 'Hill', '9998887717', TRUE),
(24, 'student18_it@college.edu', '$2a$10$8.t9MihT.1G/.x.XvLwBfOa7V6wTaehLg4dpx3C/V78oBtyj9xW7K', 'STUDENT', 'Rachel', 'Scott', '9998887718', TRUE),
(25, 'student19_it@college.edu', '$2a$10$8.t9MihT.1G/.x.XvLwBfOa7V6wTaehLg4dpx3C/V78oBtyj9xW7K', 'STUDENT', 'Sam', 'Green', '9998887719', TRUE),
(26, 'student20_it@college.edu', '$2a$10$8.t9MihT.1G/.x.XvLwBfOa7V6wTaehLg4dpx3C/V78oBtyj9xW7K', 'STUDENT', 'Tina', 'Baker', '9998887720', TRUE);

-- ============================================================================
-- 6. Insert Profiles (Admin, Faculty, Students)
-- ============================================================================
-- Admin Profile
INSERT INTO admin_profiles (admin_id, user_id, employee_id) VALUES
(1, 1, 'ADM001');

-- Faculty Profiles
INSERT INTO faculty (faculty_id, user_id, employee_id, department_id, designation) VALUES
(1, 2, 'FAC001', 1, 'Professor'),
(2, 3, 'FAC002', 1, 'Associate Professor'),
(3, 4, 'FAC003', 2, 'Assistant Professor'),
(4, 5, 'FAC004', 2, 'Assistant Professor'),
(5, 6, 'FAC005', 3, 'Professor');

-- Student Profiles (Linked to Courses: CSE=1, ECE=2, IT=3)
INSERT INTO students (student_id, user_id, register_number, course_id) VALUES
(1, 7, 'REG001', 1),
(2, 8, 'REG002', 1),
(3, 9, 'REG003', 1),
(4, 10, 'REG004', 1),
(5, 11, 'REG005', 1),
(6, 12, 'REG006', 1),
(7, 13, 'REG007', 1),
(8, 14, 'REG008', 1),
(9, 15, 'REG009', 2),
(10, 16, 'REG010', 2),
(11, 17, 'REG011', 2),
(12, 18, 'REG012', 2),
(13, 19, 'REG013', 2),
(14, 20, 'REG014', 2),
(15, 21, 'REG015', 3),
(16, 22, 'REG016', 3),
(17, 23, 'REG017', 3),
(18, 24, 'REG018', 3),
(19, 25, 'REG019', 3),
(20, 26, 'REG020', 3);

-- ============================================================================
-- 7. Insert Student Enrollments
-- CSE Students (1-8): Sem 3. 1-4 to Sec A (1), 5-8 to Sec B (2)
-- ECE Students (9-14): Sem 5. 9-11 to Sec A (3), 12-14 to Sec B (4)
-- IT Students (15-20): Sem 1. 15-17 to Sec A (5), 18-20 to Sec B (6)
-- Term: Academic Year 2026-2027 (ID: 2)
-- ============================================================================
INSERT INTO student_semester_enrollments (student_id, academic_year_id, semester_id, section_id, enrollment_status) VALUES
-- CSE Section A (Semester 3)
(1, 2, 3, 1, 'ACTIVE'),
(2, 2, 3, 1, 'ACTIVE'),
(3, 2, 3, 1, 'ACTIVE'),
(4, 2, 3, 1, 'ACTIVE'),
-- CSE Section B (Semester 3)
(5, 2, 3, 2, 'ACTIVE'),
(6, 2, 3, 2, 'ACTIVE'),
(7, 2, 3, 2, 'ACTIVE'),
(8, 2, 3, 2, 'ACTIVE'),
-- ECE Section A (Semester 5)
(9, 2, 5, 3, 'ACTIVE'),
(10, 2, 5, 3, 'ACTIVE'),
(11, 2, 5, 3, 'ACTIVE'),
-- ECE Section B (Semester 5)
(12, 2, 5, 4, 'ACTIVE'),
(13, 2, 5, 4, 'ACTIVE'),
(14, 2, 5, 4, 'ACTIVE'),
-- IT Section A (Semester 1)
(15, 2, 1, 5, 'ACTIVE'),
(16, 2, 1, 5, 'ACTIVE'),
(17, 2, 1, 5, 'ACTIVE'),
-- IT Section B (Semester 1)
(18, 2, 1, 6, 'ACTIVE'),
(19, 2, 1, 6, 'ACTIVE'),
(20, 2, 1, 6, 'ACTIVE');

-- ============================================================================
-- 8. Insert Subjects (Syllabus)
-- CSE: Sem 3. ECE: Sem 5. IT: Sem 1.
-- ============================================================================
INSERT INTO subjects (subject_id, course_id, subject_name, subject_code, semester_id) VALUES
-- BTECH-CSE Subjects
(1, 1, 'Data Structures & Algorithms', 'CS301', 3),
(2, 1, 'Object Oriented Programming', 'CS302', 3),
-- BTECH-ECE Subjects
(3, 2, 'Digital Signal Processing', 'EC501', 5),
(4, 2, 'Microprocessors & Microcontrollers', 'EC502', 5),
-- MTECH-IT Subjects
(5, 3, 'Advanced Database Systems', 'IT101', 1),
(6, 3, 'Cloud Computing Technologies', 'IT102', 1);

-- ============================================================================
-- 9. Insert Subject Allocations (Teaching Assignments for 2026-2027)
-- ============================================================================
INSERT INTO subject_allocations (allocation_id, subject_id, faculty_id, academic_year_id, section_id) VALUES
-- CSE Allocations (Faculty 1 teaches CS301 to Sec A & B; Faculty 2 teaches CS302 to Sec A & B)
(1, 1, 1, 2, 1), -- CS301 (DSA) to CSE Sec A by Alan Turing
(2, 1, 1, 2, 2), -- CS301 (DSA) to CSE Sec B by Alan Turing
(3, 2, 2, 2, 1), -- CS302 (OOP) to CSE Sec A by Grace Hopper
(4, 2, 2, 2, 2), -- CS302 (OOP) to CSE Sec B by Grace Hopper

-- ECE Allocations (Faculty 3 teaches EC501 to Sec A & B; Faculty 4 teaches EC502 to Sec A)
(5, 3, 3, 2, 3), -- EC501 (DSP) to ECE Sec A by Nikola Tesla
(6, 3, 3, 2, 4), -- EC501 (DSP) to ECE Sec B by Nikola Tesla
(7, 4, 4, 2, 3), -- EC502 (Micro) to ECE Sec A by Marie Curie

-- IT Allocations (Faculty 5 teaches IT101 to Sec A)
(8, 5, 5, 2, 5); -- IT101 (Adv DB) to IT Sec A by Tim Berners-Lee

-- ============================================================================
-- 10. Insert Attendance Sessions
-- ============================================================================
INSERT INTO attendance_sessions (session_id, allocation_id, session_date, start_time, end_time, qr_token, expiry_time, status) VALUES
-- Sessions for DSA, CSE Section A (Allocation 1)
(1, 1, '2026-07-19', '09:00:00', '10:00:00', 'qr_tok_dsa_sec_a_sess_1', '2026-07-19 10:15:00', 'CLOSED'),
(2, 1, '2026-07-19', '11:00:00', '12:00:00', 'qr_tok_dsa_sec_a_sess_2', '2026-07-19 12:15:00', 'OPEN'),

-- Session for DSP, ECE Section A (Allocation 5)
(3, 5, '2026-07-19', '10:00:00', '11:00:00', 'qr_tok_dsp_sec_a_sess_1', '2026-07-19 10:45:00', 'CLOSED');

-- ============================================================================
-- 11. Insert Attendance Records (Logs)
-- ============================================================================
INSERT INTO attendance_records (attendance_id, session_id, student_id, attendance_time, status) VALUES
-- Session 1 (DSA, CSE Sec A): Eligible students: 1, 2, 3, 4
(1, 1, 1, '2026-07-19 09:05:12', 'PRESENT'), -- Alice present
(2, 1, 2, '2026-07-19 09:12:45', 'PRESENT'), -- Bob present
(3, 1, 3, '2026-07-19 09:00:00', 'ABSENT'),  -- Charlie absent (marked by default/faculty)
(4, 1, 4, '2026-07-19 09:02:18', 'PRESENT'), -- David present

-- Session 2 (DSA, CSE Sec A - Open session): Eligible students: 1, 2, 3, 4
(5, 2, 1, '2026-07-19 11:03:10', 'PRESENT'), -- Alice scans
(6, 2, 2, '2026-07-19 11:14:02', 'PRESENT'), -- Bob scans
-- David and Charlie have not scanned yet (will be marked absent if closed)

-- Session 3 (DSP, ECE Sec A): Eligible students: 9, 10, 11
(7, 3, 9, '2026-07-19 10:02:59', 'PRESENT'),  -- Ian present
(8, 3, 10, '2026-07-19 10:07:34', 'PRESENT'), -- Julia present
(9, 3, 11, '2026-07-19 10:00:00', 'EXCUSED'); -- Kevin Excused (authorized absence)
