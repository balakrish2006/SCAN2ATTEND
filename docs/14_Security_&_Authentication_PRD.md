# SCAN2ATTEND Security & Authentication PRD
## Product Requirements Document

---

# Purpose

This document defines the security architecture for the SCAN2ATTEND backend.

Every generated authentication, authorization, and security component must strictly follow these requirements.

---

# Project Information

Project Name

SCAN2ATTEND – QR-Based Attendance Management System

Backend

Spring Boot

Language

Java 17

Security Framework

Spring Security

Authentication

JWT (JSON Web Token)

Password Encryption

BCrypt

---

# Security Objectives

The system must

- Protect all secured APIs
- Authenticate users using JWT
- Authorize users based on roles
- Encrypt passwords
- Prevent unauthorized access
- Prevent password exposure
- Protect sensitive endpoints

---

# User Roles

Three system roles exist.

ADMIN

Full system access.

Responsible for

- Departments
- Courses
- Faculty
- Students
- Subjects
- Reports
- Dashboard

FACULTY

Responsible for

- Attendance Sessions
- QR Generation
- Attendance Reports
- Student Attendance

STUDENT

Responsible for

- Login
- QR Attendance
- Attendance History
- Profile

---

# Authentication Flow

User

↓

Login Request

↓

Authentication Manager

↓

User Details Service

↓

Password Verification (BCrypt)

↓

Generate JWT

↓

Return JWT

↓

Use JWT for all secured APIs

---

# JWT Requirements

JWT must contain

- userId
- email
- role

JWT should

- Expire after configurable duration
- Be signed using a secret key
- Never expose password
- Never expose sensitive data

---

# Password Rules

Passwords

Must be encrypted using BCrypt.

Never store plain text passwords.

Never return passwords in APIs.

Never log passwords.

---

# Login Endpoint

POST

/api/auth/login

Request

LoginRequest

Response

LoginResponse

Response includes

- JWT Token
- User ID
- Full Name
- Email
- Role

---

# Public Endpoints

Accessible without authentication

POST

/api/auth/login

GET

/actuator/health (optional)

Everything else requires JWT.

---

# Protected Endpoints

Require authentication

/api/admin/**

/api/faculty/**

/api/student/**

/api/attendance/**

/api/reports/**

---

# Authorization Rules

ADMIN

Full access.

FACULTY

Cannot manage Admin users.

Cannot modify Departments.

Cannot modify Courses.

Can create Attendance Sessions.

Can manage Attendance.

STUDENT

Read-only profile.

Mark attendance.

View attendance history.

Cannot modify system data.

---

# Spring Security Configuration

Use

SecurityFilterChain

Do not use deprecated WebSecurityConfigurerAdapter.

Disable CSRF for REST APIs.

Use Stateless Sessions.

Enable JWT Filter.

---

# Required Security Components

Generate

SecurityConfig

JwtAuthenticationFilter

JwtService

CustomUserDetailsService

AuthenticationController

AuthenticationService

BCryptPasswordEncoder

JwtUtil (if required)

---

# Exception Handling

Handle

Invalid Token

Expired Token

Unauthorized Access

Access Denied

Authentication Failure

Return consistent JSON.

Example

{
  "success": false,
  "message": "Invalid or expired token."
}

---

# Password Policy

Minimum Length

8

Recommended

- Uppercase
- Lowercase
- Number
- Special Character

Passwords should be validated before encryption.

---

# CORS Configuration

Allow

Frontend URL

Configurable.

Allow

GET

POST

PUT

DELETE

PATCH

OPTIONS

---

# Session Policy

STATELESS

Never use HTTP Session.

Authentication depends only on JWT.

---

# Audit Logging

Log

Successful Login

Failed Login

Logout

Unauthorized Access

Role Violations

Never log passwords.

---

# API Response Standards

Success

{
  "success": true,
  "message": "",
  "data": {}
}

Failure

{
  "success": false,
  "message": "",
  "errors": []
}

---

# Security Best Practices

Always

Use constructor injection.

Validate JWT.

Validate roles.

Encrypt passwords.

Use HTTPS in production.

Avoid exposing internal exceptions.

---

# AI Generation Rules

Generate

- SecurityConfig
- JwtAuthenticationFilter
- JwtService
- AuthenticationController
- AuthenticationService
- CustomUserDetailsService
- Password Encoder
- Login DTOs

Do Not

Generate insecure authentication.

Store passwords in plain text.

Use deprecated Spring Security APIs.

Hardcode credentials.

Skip role validation.

---

# Success Criteria

The generated security system must

- Compile successfully
- Authenticate users
- Generate JWT
- Validate JWT
- Support ADMIN
- Support FACULTY
- Support STUDENT
- Protect secured endpoints
- Use BCrypt
- Follow Spring Security best practices