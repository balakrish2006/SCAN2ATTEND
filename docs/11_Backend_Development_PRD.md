# SCAN2ATTEND Backend Development PRD
## Product Requirements Document

---

# Project Information

## Project Name

**SCAN2ATTEND – QR-Based Attendance Management System**

## Version

1.0

## Backend Technology Stack

- Java 17 (Temurin)
- Spring Boot 4.x
- Spring Security
- Spring Data JPA
- Hibernate ORM
- MySQL 8
- Maven
- Lombok
- Jakarta Validation
- JWT Authentication

---

# Objective

Develop a secure, scalable, modular, and production-ready backend for SCAN2ATTEND.

The backend should expose REST APIs that allow:

- User Authentication
- Student Management
- Faculty Management
- Department Management
- Course Management
- Subject Management
- QR Attendance
- Attendance Reports
- Dashboard Analytics

---

# Development Principles

The backend must follow

- SOLID Principles
- Clean Architecture
- Layered Architecture
- REST API Standards
- Object-Oriented Programming
- Separation of Concerns

---

# Package Structure

```text
com.scan2attend

config
controller
dto
    request
    response
entity
enums
exception
repository
security
service
    impl
util
```

---

# Architecture

Client

↓

REST Controller

↓

Service Layer

↓

Repository Layer

↓

MySQL Database

---

# Database

Database Name

scan2attend_db

The backend must map exactly to the existing database.

Never modify the schema automatically.

Use

```properties
spring.jpa.hibernate.ddl-auto=none
```

---

# Entity Development Rules

Each entity must

- use @Entity
- use @Table
- use Lombok annotations
- use proper JPA relationships
- use validation annotations
- map exactly to SQL schema
- avoid unnecessary business logic

Example annotations

- @Getter
- @Setter
- @NoArgsConstructor
- @AllArgsConstructor
- @Builder

---

# Repository Rules

Every entity has one repository.

Repositories must extend

JpaRepository<Entity, Long>

Repository interfaces should not contain unnecessary custom queries unless required.

---

# Service Layer Rules

Every module contains

Interface

Example

UserService

Implementation

UserServiceImpl

Business logic must never exist inside controllers.

---

# Controller Rules

Controllers expose REST APIs only.

No business logic.

Use

@RestController

@RequestMapping

Return

ResponseEntity

---

# DTO Rules

Never expose entity objects directly.

Always use

Request DTO

Response DTO

Example

LoginRequest

LoginResponse

StudentRequest

StudentResponse

AttendanceRequest

AttendanceResponse

---

# Validation Rules

Use Jakarta Validation

@NotNull

@NotBlank

@Email

@Size

@Pattern

Validate all incoming requests.

---

# Exception Handling

Use

GlobalExceptionHandler

Return

- 400
- 401
- 403
- 404
- 500

Use consistent JSON error responses.

---

# Security

Authentication

JWT

Password Encryption

BCrypt

Roles

ADMIN

FACULTY

STUDENT

No endpoint should expose sensitive data.

---

# JWT Rules

Generate token after login.

Validate token on every request.

Store

- userId
- email
- role

inside JWT.

---

# API Standards

Plural resource names.

Example

/api/students

/api/faculty

/api/subjects

/api/attendance

HTTP Methods

GET

POST

PUT

DELETE

PATCH only when necessary.

---

# Naming Convention

Classes

PascalCase

Variables

camelCase

Constants

UPPER_CASE

Database

snake_case

---

# Logging

Use SLF4J

Never use

System.out.println()

---

# Response Format

Every successful response

```json
{
  "success": true,
  "message": "",
  "data": {}
}
```

Every error response

```json
{
  "success": false,
  "message": "",
  "errors": []
}
```

---

# Code Standards

- Small methods
- Single responsibility
- Constructor injection
- No field injection
- No duplicate code
- Clean comments only when necessary

---

# Development Order

Phase 1

Entities

1 User

2 Department

3 Course

4 Section

5 Semester

6 AcademicYear

7 AdminProfile

8 Faculty

9 Student

10 StudentSemesterEnrollment

11 Subject

12 SubjectAllocation

13 AttendanceSession

14 AttendanceRecord

---

Phase 2

Repositories

---

Phase 3

DTOs

---

Phase 4

Services

---

Phase 5

Controllers

---

Phase 6

Security

JWT

Authentication

Authorization

---

Phase 7

Testing

---

# AI Generation Rules

When generating code

Never change

- package names
- table names
- database schema
- API naming conventions

Always generate

- clean code
- production-ready code
- JavaDoc where useful
- consistent formatting

Never generate placeholder code unless explicitly requested.

---

# Success Criteria

Backend must

- compile without errors
- connect to MySQL
- pass CRUD operations
- use JWT authentication
- follow REST standards
- support future frontend integration
- be easy to maintain