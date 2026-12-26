# SCAN2ATTEND AI Workflow & Development Guide
## Developer Handbook

---

# Project Information

Project Name

SCAN2ATTEND – QR-Based Attendance Management System

Project Type

College Mini Project

Development Methodology

Software Development Life Cycle (SDLC)

Architecture

Layered Architecture

Development Approach

AI-Assisted Full Stack Development

---

# Purpose

This guide defines the complete AI-assisted development workflow for the SCAN2ATTEND project.

It explains

- Which AI tool performs which task
- Development sequence
- Coding standards
- Review process
- Integration strategy
- Quality checkpoints

The objective is to ensure every generated component follows the same architecture and quality standards.

---

# Development Team

Software Architect

ChatGPT

UI/UX Designer

Stitch AI

Frontend Generator

Antigravity

Backend Development

Antigravity + ChatGPT

Database

MySQL Workbench

Backend IDE

IntelliJ IDEA

Frontend IDE

VS Code

Version Control

Git (Optional)

---

# AI Responsibilities

## ChatGPT

Responsible for

- SDLC Planning
- System Architecture
- Database Design
- Backend Architecture
- API Design
- Security Design
- Documentation
- Code Review
- Debugging
- Optimization
- Viva Preparation

ChatGPT should always act as the Software Architect.

---

## Stitch AI

Responsible for

- UI Design
- UX Flow
- Dashboard Design
- Responsive Layout
- Mobile-first Design
- Color System
- Component Design

Stitch AI should never generate backend logic.

---

## Antigravity

Responsible for

- Entity Generation
- Repository Generation
- DTO Generation
- Service Generation
- Controller Generation
- Frontend Code Generation
- API Integration
- CRUD Operations

Antigravity should always follow the PRDs.

---

## IntelliJ IDEA

Responsible for

- Spring Boot Development
- Dependency Management
- Debugging
- Running Backend
- Maven Build
- API Development

---

## VS Code

Responsible for

- Frontend Development
- HTML
- CSS
- JavaScript
- Bootstrap
- UI Customization

---

## MySQL Workbench

Responsible for

- Database
- Query Testing
- SQL Development
- Sample Data
- Performance Verification

---

# Development Workflow

Planning

↓

Documentation

↓

Database Design

↓

Database Implementation

↓

Backend Project Setup

↓

Entity Generation

↓

Repository Generation

↓

DTO Generation

↓

Service Generation

↓

Controller Generation

↓

JWT Security

↓

API Testing

↓

UI Design

↓

Frontend Generation

↓

Frontend Integration

↓

System Testing

↓

Deployment

---

# Project Folder Structure

SCAN2ATTEND/

database/

backend/

frontend/

docs/

assets/

screenshots/

presentation/

report/

README.md

---

# Backend Development Workflow

Design

↓

Review

↓

Generate

↓

Compile

↓

Run

↓

Test

↓

Review Again

↓

Commit

Never skip testing.

---

# Frontend Development Workflow

Design Screen

↓

Review UI

↓

Generate Code

↓

Responsive Testing

↓

API Integration

↓

UI Testing

↓

Final Review

---

# AI Prompt Workflow

Before asking Antigravity to generate code

Always attach

Backend PRD

Entity PRD

API PRD

Security PRD

Frontend PRD (if frontend)

This ensures consistent output.

---

# Prompt Template

Project

SCAN2ATTEND

Task

[Describe Feature]

Reference Documents

- Backend Development PRD
- Entity Generation PRD
- API Generation PRD
- Security PRD
- Frontend Integration PRD

Requirements

- Production-ready
- Java 17
- Spring Boot
- Clean Architecture
- Follow project standards
- No placeholder code

---

# Code Review Checklist

Before accepting AI-generated code

Verify

Compiles successfully

Correct package

Correct imports

No duplicate code

Proper naming

Validation present

Security considered

Follows PRD

No hardcoded values

Readable code

---

# Testing Checklist

Compile

Run

API Test

Database Test

Validation Test

Role Test

JWT Test

Frontend Test

Mobile Test

Bug Fix

Only then proceed to next feature.

---

# Naming Standards

Packages

lowercase

Classes

PascalCase

Variables

camelCase

Constants

UPPER_CASE

Database

snake_case

API

plural nouns

---

# Branching Strategy (Optional)

main

Stable release

develop

Development

feature/*

Feature implementation

bugfix/*

Bug fixing

---

# Git Commit Convention (Optional)

feat:

New feature

fix:

Bug fix

refactor:

Code improvement

docs:

Documentation

test:

Testing

---

# Development Milestones

Phase 1

Documentation

Phase 2

Database

Phase 3

Backend

Phase 4

Frontend

Phase 5

Integration

Phase 6

Testing

Phase 7

Deployment

---

# Quality Gates

Every phase must satisfy

Documentation Complete

Code Compiles

No Critical Bugs

Database Verified

API Tested

Responsive UI

Security Verified

Only then move to the next phase.

---

# Mini Project Success Criteria

The final system must

- Run successfully
- Authenticate users securely
- Generate QR attendance sessions
- Record attendance accurately
- Display attendance reports
- Work on desktop and mobile
- Follow SDLC principles
- Demonstrate clean architecture
- Be maintainable and extensible

---

# Future Enhancements

Face Recognition Attendance

Geo-location Validation

Push Notifications

Email Notifications

Biometric Integration

Analytics Dashboard

Cloud Deployment

Parent Portal

AI Attendance Prediction

Mobile Application

---

# Project Completion Checklist

Documentation

Database

Backend

Security

Frontend

Integration

Testing

Presentation

Project Report

Git Repository (Optional)

Deployment (Optional)

All items must be completed before project submission.

---

# Final Statement

SCAN2ATTEND is designed as a modular, scalable, AI-assisted QR-Based Attendance Management System following modern software engineering practices, SDLC methodology, and layered architecture.

Every generated component must follow the established PRDs to ensure consistency, maintainability, security, and production-quality code.