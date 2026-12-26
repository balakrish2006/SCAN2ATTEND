# SCAN2ATTEND API Generation PRD
## Product Requirements Document

---

# Purpose

This document defines the standards for generating REST APIs for the SCAN2ATTEND backend.

All generated APIs must follow REST principles, clean architecture, consistent naming conventions, and standardized request/response formats.

---

# Project Information

Project Name

SCAN2ATTEND – QR-Based Attendance Management System

Backend

Spring Boot

Language

Java 17

Framework

Spring Boot 4.x

Architecture

Layered Architecture

Database

MySQL 8

---

# API Development Principles

Every API must

- Follow REST standards
- Use ResponseEntity
- Validate input
- Return consistent JSON responses
- Handle exceptions globally
- Never expose entity objects directly
- Use DTOs
- Use Service layer only

---

# API Layers

Every feature must contain

Controller

↓

Service Interface

↓

Service Implementation

↓

Repository

↓

Database

Controllers must never access repositories directly.

---

# Controller Standards

Use

@RestController

@RequestMapping

Example

/api/students

/api/faculty

/api/attendance

Use constructor injection.

Never use field injection.

---

# URL Naming Convention

Correct

/api/students

/api/faculty

/api/subjects

/api/departments

/api/attendance

Incorrect

/getStudent

/addStudent

/deleteStudent

---

# HTTP Methods

GET

Retrieve data

POST

Create new record

PUT

Update existing record

DELETE

Delete record

PATCH

Partial update only when necessary

---

# Request DTO Rules

Every POST and PUT request must use Request DTOs.

Examples

StudentRequest

FacultyRequest

LoginRequest

AttendanceRequest

Never expose Entity classes.

---

# Response DTO Rules

Every response must use Response DTOs.

Examples

StudentResponse

FacultyResponse

AttendanceResponse

DashboardResponse

LoginResponse

---

# Validation Rules

All request DTOs must use Jakarta Validation.

Examples

@NotNull

@NotBlank

@Email

@Size

@Pattern

Use @Valid in controller methods.

---

# Response Format

Successful Response

```json
{
  "success": true,
  "message": "Student created successfully",
  "data": {}
}
```

Error Response

```json
{
  "success": false,
  "message": "Validation failed",
  "errors": []
}
```

---

# HTTP Status Codes

200

OK

201

Created

204

No Content

400

Bad Request

401

Unauthorized

403

Forbidden

404

Not Found

409

Conflict

500

Internal Server Error

---

# Exception Handling

Never use try-catch inside controllers.

Use

GlobalExceptionHandler

Handle

ValidationException

EntityNotFoundException

AuthenticationException

AccessDeniedException

DatabaseException

Generic Exception

---

# Logging

Use

SLF4J Logger

Log

Create

Update

Delete

Authentication

Errors

Never use

System.out.println()

---

# Pagination

Large datasets must support

page

size

sort

Spring Pageable should be used.

---

# Search

Provide search endpoints where applicable.

Example

GET

/api/students/search

Query Parameters

name

registerNumber

course

department

---

# Filtering

Support filtering

Attendance

Course

Department

Semester

Academic Year

Faculty

---

# Sorting

Allow sorting

name

createdDate

attendancePercentage

registerNumber

---

# API Documentation

Controllers should contain JavaDoc.

Methods should have meaningful descriptions.

---

# Business Logic Rules

Business logic belongs inside Service.

Controllers should

Receive request

↓

Validate request

↓

Call Service

↓

Return Response

---

# Security Rules

Every protected endpoint must require JWT.

Public Endpoints

/api/auth/login

/api/auth/refresh

Everything else requires authentication.

---

# AI Generation Rules

Generate

Controller

↓

Service Interface

↓

Service Implementation

↓

Repository

↓

DTOs

↓

Validation

↓

Exception handling

Do not

Generate placeholder methods

Skip validation

Expose Entity objects

Write business logic in Controller

Ignore ResponseEntity

---

# Module Development Order

Authentication

↓

Departments

↓

Courses

↓

Sections

↓

Semesters

↓

Academic Years

↓

Faculty

↓

Students

↓

Subjects

↓

Subject Allocation

↓

Attendance Sessions

↓

Attendance Records

↓

Dashboard

↓

Reports

---

# Success Criteria

Generated APIs must

Compile successfully

Follow REST principles

Return standardized responses

Use DTOs

Use validation

Support JWT

Be production-ready

Follow project architecture

Remain consistent across all modules.