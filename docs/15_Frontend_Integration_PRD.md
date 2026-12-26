# SCAN2ATTEND Frontend Integration PRD
## Product Requirements Document

---

# Purpose

This document defines the standards for integrating the SCAN2ATTEND frontend with the Spring Boot backend.

The frontend will be designed using Stitch AI and implemented using Antigravity. The backend will be developed using Spring Boot.

The objective is to maintain a clean separation between UI, business logic, and database while ensuring consistent API communication.

---

# Project Information

Project Name

SCAN2ATTEND – QR-Based Attendance Management System

Frontend

- HTML5
- CSS3
- JavaScript (ES6)
- Bootstrap 5

UI Design

Stitch AI

Frontend Development

Antigravity

Backend

Spring Boot

Database

MySQL 8

---

# Frontend Objectives

The frontend must

- Be responsive
- Be mobile-friendly
- Use a modern dashboard layout
- Consume REST APIs only
- Never connect directly to MySQL
- Never contain business logic
- Never store passwords

---

# Design Principles

Use

- Material Design principles
- Modern card layouts
- Responsive navigation
- Minimal animations
- Consistent colors
- Clean typography

The UI should look professional and suitable for a college ERP system.

---

# Responsive Design

Support

Desktop

Laptop

Tablet

Mobile

The interface should automatically adapt to different screen sizes.

---

# Application Structure

Frontend

↓

API Layer

↓

Spring Boot Backend

↓

MySQL Database

No direct database communication is allowed.

---

# Folder Structure

frontend/

assets/

css/

js/

images/

pages/

components/

services/

utils/

index.html

---

# UI Screens

The application must contain

Splash Screen

Login

Forgot Password (optional)

Admin Dashboard

Faculty Dashboard

Student Dashboard

Department Management

Course Management

Section Management

Semester Management

Academic Year Management

Faculty Management

Student Management

Subject Management

Subject Allocation

QR Attendance Session

QR Scanner

Attendance History

Attendance Reports

Profile

Settings

---

# Dashboard Requirements

Admin Dashboard

Display

- Total Students
- Total Faculty
- Departments
- Courses
- Attendance Statistics
- Recent Activity

Faculty Dashboard

Display

- Today's Classes
- QR Sessions
- Attendance Reports
- Assigned Subjects

Student Dashboard

Display

- Attendance Percentage
- Attendance History
- Today's Classes
- QR Scan Button
- Profile

---

# Navigation

Provide

Sidebar Navigation

Top Navigation Bar

Breadcrumbs

Profile Menu

Logout

Navigation must remain consistent throughout the application.

---

# API Communication

Frontend communicates only through REST APIs.

Base URL

http://localhost:8080/api

All requests use

JSON

Content-Type

application/json

---

# Authentication

Login

↓

Receive JWT

↓

Store JWT securely

↓

Attach JWT in Authorization Header

Authorization

Bearer <token>

Never expose JWT in URLs.

---

# API Service Layer

Create reusable JavaScript service modules.

Examples

authService.js

studentService.js

facultyService.js

attendanceService.js

reportService.js

Every API call must go through these service files.

---

# State Management

Store

Current User

JWT

Role

Theme Preference (optional)

Avoid storing sensitive information.

---

# Forms

Every form should include

Validation

Error Messages

Loading Indicator

Success Notification

Reset Option

---

# Validation

Validate

Email

Password

Phone Number

Register Number

Required Fields

Display validation errors before submitting.

---

# Error Handling

Display

404

Unauthorized

Forbidden

Network Error

Server Error

Validation Error

Use friendly user messages.

Never expose backend stack traces.

---

# Loading States

Display loading indicators while

Logging in

Fetching data

Submitting forms

Generating reports

Creating QR Sessions

---

# Notifications

Use toast notifications for

Success

Error

Warning

Information

Avoid browser alert boxes.

---

# QR Code Integration

Faculty

Generate QR Code

↓

Student

Scan QR Code

↓

Backend Validation

↓

Attendance Recorded

QR should expire after the configured duration.

---

# Security Rules

Never expose

Database credentials

API secrets

JWT secret

Never hardcode credentials.

Always use Authorization Header.

---

# API Standards

Every request

Content-Type

application/json

Every response

Consistent JSON

Use HTTP status codes correctly.

---

# File Uploads

Support

Profile Photo Upload

Future Document Upload

Use multipart/form-data.

---

# Theme

Default

Light Theme

Future Enhancement

Dark Mode

---

# Accessibility

Buttons

Readable fonts

Keyboard navigation

Color contrast

Responsive layouts

---

# Browser Support

Chrome

Edge

Firefox

Safari

Latest two versions.

---

# Performance

Minimize API calls.

Reuse components.

Lazy load pages where appropriate.

Optimize images.

---

# AI Generation Rules

Generate

Responsive UI

Reusable components

Modular JavaScript

Bootstrap layouts

API service layer

Role-based navigation

Do Not

Connect directly to MySQL

Hardcode URLs

Duplicate components

Mix business logic into UI

---

# Integration Flow

Stitch AI

↓

Generate UI Design

↓

Antigravity

↓

Generate Frontend Code

↓

Connect APIs

↓

Spring Boot

↓

MySQL

---

# Success Criteria

Frontend must

Compile without errors

Display correctly on desktop and mobile

Authenticate using JWT

Communicate only through REST APIs

Support all user roles

Remain responsive

Be easy to maintain

Be production-ready