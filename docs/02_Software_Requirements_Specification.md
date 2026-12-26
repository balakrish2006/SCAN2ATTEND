SCAN2ATTEND – Software Requirements Specification (SRS)
=======================================================

**Project Title:** SCAN2ATTEND: A QR-Based Attendance Management System

**Version:** 1.0

**Development Methodology:** Software Development Life Cycle (SDLC)

1\. Introduction
================

1.1 Purpose
-----------

The purpose of this Software Requirements Specification (SRS) is to define the functional and non-functional requirements of the **SCAN2ATTEND** system. This document serves as the primary reference for developers, testers, project guides, and stakeholders throughout the software development process.

The SRS describes the overall functionality, system constraints, user roles, business rules, and software requirements that will guide the implementation of the application.

1.2 Project Description
-----------------------

SCAN2ATTEND is a responsive web-based attendance management system that automates classroom attendance using dynamically generated QR codes. Faculty members generate a unique QR code for each class session, and students scan the QR code using their mobile devices to record attendance.

The system is designed to reduce manual attendance work, improve accuracy, prevent duplicate attendance entries, and simplify attendance reporting.

1.3 Intended Audience
---------------------

This document is intended for:

*   Project Guide
    
*   Developers
    
*   Testers
    
*   Students
    
*   Faculty Members
    
*   College Administration
    

1.4 Project Scope
-----------------

The system will provide:

*   Secure user authentication
    
*   QR-based attendance recording
    
*   Student management
    
*   Faculty management
    
*   Department management
    
*   Subject management
    
*   Attendance reports
    
*   Dashboard analytics
    
*   Mobile-friendly interface
    

Future enhancements such as GPS verification, face recognition, and mobile applications are outside the scope of this mini project.

2\. Overall Description
=======================

2.1 Product Perspective
-----------------------

SCAN2ATTEND is a standalone web application that digitizes attendance management. It integrates authentication, academic management, QR-based attendance, reporting, and dashboards into a single platform.

2.2 Product Functions
---------------------

The system shall:

*   Authenticate users securely.
    
*   Allow administrators to manage academic data.
    
*   Allow faculty to generate dynamic QR codes.
    
*   Allow students to scan QR codes.
    
*   Record attendance automatically.
    
*   Generate attendance reports.
    
*   Display attendance statistics.
    

2.3 User Classes
----------------

### Administrator

Responsibilities:

*   Manage departments
    
*   Manage faculty
    
*   Manage students
    
*   Manage subjects
    
*   View reports
    
*   Monitor attendance statistics
    

### Faculty

Responsibilities:

*   Login
    
*   Generate QR code
    
*   Conduct attendance
    
*   View attendance records
    
*   Edit attendance
    
*   Download reports
    

### Student

Responsibilities:

*   Login
    
*   Scan QR code
    
*   View attendance history
    
*   View attendance percentage
    
*   Manage profile
    

3\. Functional Requirements
===========================

FR-01 User Authentication
-------------------------

The system shall allow users to log in securely using registered credentials.

FR-02 Role-Based Access
-----------------------

The system shall provide different access permissions for:

*   Administrator
    
*   Faculty
    
*   Student
    

FR-03 Student Management
------------------------

The administrator shall be able to:

*   Add students
    
*   Edit students
    
*   Delete students
    
*   Search students
    

FR-04 Faculty Management
------------------------

The administrator shall be able to:

*   Add faculty
    
*   Edit faculty
    
*   Delete faculty
    
*   Assign faculty to subjects
    

FR-05 Department Management
---------------------------

The administrator shall manage:

*   Departments
    
*   Courses
    
*   Semesters
    
*   Subjects
    

FR-06 QR Code Generation
------------------------

The faculty shall generate a unique QR code for every attendance session.

Each QR code shall contain:

*   Session ID
    
*   Subject ID
    
*   Faculty ID
    
*   Date
    
*   Time
    
*   Expiry Time
    
*   Secure Token
    

FR-07 QR Validation
-------------------

The system shall validate:

*   QR expiration
    
*   Student eligibility
    
*   Duplicate scans
    
*   Session validity
    

Attendance shall be recorded only after successful validation.

FR-08 Attendance Management
---------------------------

The system shall:

*   Record attendance
    
*   Update attendance history
    
*   Maintain attendance logs
    

FR-09 Attendance Reports
------------------------

The system shall generate:

*   Daily reports
    
*   Monthly reports
    
*   Subject-wise reports
    
*   Student-wise reports
    

FR-10 Dashboard
---------------

The system shall display:

### Administrator

*   Total Students
    
*   Total Faculty
    
*   Overall Attendance
    

### Faculty

*   Classes Conducted
    
*   Today's Attendance
    
*   Attendance Summary
    

### Student

*   Attendance Percentage
    
*   Subject-wise Attendance
    
*   Attendance Calendar
    

4\. Non-Functional Requirements
===============================

Performance
-----------

*   The system should respond quickly during login and attendance operations.
    
*   QR validation should complete within a few seconds.
    

Security
--------

*   Passwords shall be encrypted.
    
*   JWT authentication shall be used.
    
*   Role-based authorization shall be implemented.
    

Reliability
-----------

*   Attendance records shall be stored accurately.
    
*   The system shall prevent duplicate attendance entries.
    

Availability
------------

The application shall be available during college working hours with minimal downtime.

Usability
---------

The user interface shall be simple, intuitive, and mobile-friendly.

Maintainability
---------------

The project shall follow a modular architecture to simplify future enhancements and maintenance.

5\. Business Rules
==================

*   A student can mark attendance only once for a session.
    
*   QR codes expire after a predefined time.
    
*   Only the assigned faculty can generate attendance for a class.
    
*   Students can view only their own attendance.
    
*   Faculty can edit attendance only within the allowed time period.
    
*   Administrators have complete system access.
    

6\. Assumptions
===============

*   Every student has a unique roll number.
    
*   Every faculty member has a unique employee ID.
    
*   Students possess smartphones capable of scanning QR codes.
    
*   Internet connectivity is available within the campus.
    
*   Users access the system using modern web browsers.
    

7\. Constraints
===============

*   This project is developed as a responsive web application.
    
*   MySQL is used as the database.
    
*   Spring Boot is used for backend development.
    
*   QR-based attendance is the primary attendance mechanism.
    
*   Face recognition and GPS verification are not included in this version.
    

8\. Acceptance Criteria
=======================

The project shall be considered complete when:

*   Users can log in successfully.
    
*   Faculty can generate dynamic QR codes.
    
*   Students can scan QR codes and mark attendance.
    
*   Attendance records are stored correctly.
    
*   Reports are generated successfully.
    
*   Dashboards display accurate information.
    
*   The application works properly on desktop and mobile devices.
    

9\. Future Enhancements
=======================

*   GPS-Based Attendance Verification
    
*   Face Recognition Attendance
    
*   Mobile Application
    
*   Email Notifications
    
*   Push Notifications
    
*   AI-Based Attendance Analytics
    
*   Parent Portal
    
*   Biometric Integration
    

10\. Conclusion
===============

This Software Requirements Specification defines the complete functional and non-functional requirements of the SCAN2ATTEND system. It establishes a clear understanding of the project's objectives, features, user roles, and operational constraints. This document will serve as the primary reference for the design, implementation, testing, and maintenance phases of the project, ensuring that the final application meets the intended goals and provides a secure, efficient, and user-friendly attendance management solution.