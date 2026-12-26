SCAN2ATTEND – Database Design
=============================

**Project Title:** SCAN2ATTEND: A QR-Based Attendance Management System

**Version:** 1.0

**Database Management System:** MySQL 8.0

1\. Introduction
================

1.1 Purpose
-----------

This document defines the database design for the SCAN2ATTEND system. It describes the database schema, table structures, relationships, primary keys, foreign keys, and constraints required to support the application's functionality.

The database is designed to ensure data integrity, minimize redundancy, and provide efficient data retrieval.

2\. Database Overview
=====================

The SCAN2ATTEND database stores information related to:

*   Users
    
*   Students
    
*   Faculty
    
*   Departments
    
*   Courses
    
*   Subjects
    
*   Attendance Sessions
    
*   Attendance Records
    

The database follows relational database principles and is normalized to reduce duplicate data.

3\. Database Schema
===================

Plain textANTLR4BashCC#CSSCoffeeScriptCMakeDartDjangoDockerEJSErlangGitGoGraphQLGroovyHTMLJavaJavaScriptJSONJSXKotlinLaTeXLessLuaMakefileMarkdownMATLABMarkupObjective-CPerlPHPPowerShell.propertiesProtocol BuffersPythonRRubySass (Sass)Sass (Scss)SchemeSQLShellSwiftSVGTSXTypeScriptWebAssemblyYAMLXML`   scan2attend_db  │  ├── users  ├── departments  ├── courses  ├── subjects  ├── students  ├── faculty  ├── attendance_sessions  └── attendance_records   `

4\. Entity Relationship Overview
================================

Plain textANTLR4BashCC#CSSCoffeeScriptCMakeDartDjangoDockerEJSErlangGitGoGraphQLGroovyHTMLJavaJavaScriptJSONJSXKotlinLaTeXLessLuaMakefileMarkdownMATLABMarkupObjective-CPerlPHPPowerShell.propertiesProtocol BuffersPythonRRubySass (Sass)Sass (Scss)SchemeSQLShellSwiftSVGTSXTypeScriptWebAssemblyYAMLXML`   Department        │        ├──────────────┐        ▼              ▼  Course          Faculty        │              │        ▼              │  Subject──────────────┘        │        ▼  Attendance Session        │        ▼  Attendance Record        ▲        │  Student   `

5\. Table Descriptions
======================

5.1 Users
---------

Purpose:

Stores login information for all system users.

### Fields

FieldTypeDescriptionuser\_idBIGINTPrimary Keyfull\_nameVARCHAR(100)User NameemailVARCHAR(100)Unique EmailpasswordVARCHAR(255)Encrypted PasswordroleENUMADMIN / FACULTY / STUDENTstatusBOOLEANActive or Inactivecreated\_atTIMESTAMPAccount Creation

5.2 Departments
---------------

Purpose:

Stores department information.

### Fields

FieldTypedepartment\_idBIGINTdepartment\_nameVARCHAR(100)department\_codeVARCHAR(20)

5.3 Courses
-----------

Purpose:

Stores course information.

### Fields

FieldTypecourse\_idBIGINTdepartment\_idBIGINT (FK)course\_nameVARCHAR(100)durationINT

5.4 Subjects
------------

Purpose:

Stores academic subjects.

### Fields

FieldTypesubject\_idBIGINTcourse\_idBIGINT (FK)faculty\_idBIGINT (FK)subject\_nameVARCHAR(100)subject\_codeVARCHAR(20)semesterINT

5.5 Students
------------

Purpose:

Stores student information.

### Fields

FieldTypestudent\_idBIGINTuser\_idBIGINT (FK)register\_numberVARCHAR(30)department\_idBIGINT (FK)course\_idBIGINT (FK)semesterINTsectionVARCHAR(10)

5.6 Faculty
-----------

Purpose:

Stores faculty information.

### Fields

FieldTypefaculty\_idBIGINTuser\_idBIGINT (FK)employee\_idVARCHAR(30)department\_idBIGINT (FK)designationVARCHAR(50)

5.7 Attendance Sessions
-----------------------

Purpose:

Represents a single attendance event.

### Fields

FieldTypesession\_idBIGINTsubject\_idBIGINT (FK)faculty\_idBIGINT (FK)session\_dateDATEstart\_timeTIMEend\_timeTIMEqr\_tokenVARCHAR(255)expiry\_timeDATETIMEstatusENUM(Open, Closed)

5.8 Attendance Records
----------------------

Purpose:

Stores student attendance.

### Fields

FieldTypeattendance\_idBIGINTsession\_idBIGINT (FK)student\_idBIGINT (FK)attendance\_timeDATETIMEattendance\_statusENUM(Present, Absent)

6\. Relationships
=================

ParentChildRelationshipDepartmentCourseOne-to-ManyDepartmentFacultyOne-to-ManyDepartmentStudentOne-to-ManyCourseSubjectOne-to-ManyFacultySubjectOne-to-ManySubjectAttendance SessionOne-to-ManyAttendance SessionAttendance RecordOne-to-ManyStudentAttendance RecordOne-to-ManyUserStudentOne-to-OneUserFacultyOne-to-One

7\. Primary Keys
================

TablePrimary Keyusersuser\_iddepartmentsdepartment\_idcoursescourse\_idsubjectssubject\_idstudentsstudent\_idfacultyfaculty\_idattendance\_sessionssession\_idattendance\_recordsattendance\_id

8\. Foreign Keys
================

Child TableForeign KeyParent Tablecoursesdepartment\_iddepartmentssubjectscourse\_idcoursessubjectsfaculty\_idfacultystudentsuser\_idusersstudentsdepartment\_iddepartmentsstudentscourse\_idcoursesfacultyuser\_idusersfacultydepartment\_iddepartmentsattendance\_sessionssubject\_idsubjectsattendance\_sessionsfaculty\_idfacultyattendance\_recordssession\_idattendance\_sessionsattendance\_recordsstudent\_idstudents

9\. Database Constraints
========================

*   Every email must be unique.
    
*   Every register number must be unique.
    
*   Every employee ID must be unique.
    
*   Attendance can be marked only once per session for each student.
    
*   QR tokens must be unique.
    
*   Passwords must be stored in encrypted format.
    

10\. Normalization
==================

The database is designed up to the **Third Normal Form (3NF)**.

Benefits:

*   Eliminates duplicate data
    
*   Improves consistency
    
*   Simplifies updates
    
*   Enhances data integrity
    

11\. Indexing Strategy
======================

Indexes should be created on:

*   email
    
*   register\_number
    
*   employee\_id
    
*   subject\_code
    
*   qr\_token
    
*   session\_date
    

These indexes improve login performance, attendance searches, and report generation.

12\. Data Integrity Rules
=========================

*   A student cannot have multiple attendance records for the same session.
    
*   Attendance sessions cannot exist without an assigned subject.
    
*   Subjects must belong to a course.
    
*   Courses must belong to a department.
    
*   Faculty members must belong to a department.
    
*   Attendance records must reference valid students and sessions.
    

13\. Future Database Enhancements
=================================

The schema can be extended to include:

*   Student profile photos
    
*   Parent information
    
*   Academic years
    
*   Timetable management
    
*   Notifications
    
*   Leave management
    
*   GPS attendance logs
    
*   Face recognition metadata
    

14\. Conclusion
===============

The SCAN2ATTEND database is designed to provide a secure, scalable, and well-structured foundation for the attendance management system. The relational schema ensures efficient storage, reliable data integrity, and supports future enhancements while maintaining high performance for day-to-day attendance operations.