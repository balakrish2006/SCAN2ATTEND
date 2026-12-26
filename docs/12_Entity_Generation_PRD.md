# SCAN2ATTEND Entity Generation PRD
## Product Requirements Document

---

# Purpose

This document defines the standards and requirements for generating JPA entity classes for the SCAN2ATTEND backend.

Every entity must follow these rules to ensure consistency, maintainability, and compatibility with the existing MySQL database.

---

# Project Information

Project Name

SCAN2ATTEND – QR-Based Attendance Management System

Backend

Spring Boot

Database

MySQL 8

ORM

Hibernate / Spring Data JPA

Language

Java 17

---

# General Entity Rules

Every entity must

- Use Jakarta Persistence annotations
- Use Lombok annotations
- Match the existing MySQL schema exactly
- Never change database column names
- Never generate unnecessary fields
- Never create tables automatically
- Be production-ready

---

# Required Annotations

Every entity should contain

```java
@Entity
@Table(name = "")
```

Lombok

```java
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
```

---

# ID Rules

Primary key

```java
@Id
@GeneratedValue(strategy = GenerationType.IDENTITY)
```

Always use

Long

for primary keys.

---

# Column Mapping Rules

Every field must contain

```java
@Column(...)
```

when customization is required.

Use

nullable

unique

length

according to database schema.

Example

```java
@Column(name = "email", nullable = false, unique = true, length = 100)
```

---

# Relationship Rules

Use proper JPA relationships.

Supported

@OneToOne

@OneToMany

@ManyToOne

@ManyToMany (only if required)

Use

mappedBy

correctly.

Always define

fetch type

and

cascade type

explicitly.

---

# Fetch Strategy

Default

@ManyToOne

↓

FetchType.LAZY

@OneToMany

↓

FetchType.LAZY

@OneToOne

↓

Choose based on relationship.

Avoid unnecessary eager loading.

---

# Cascade Rules

Only use CascadeType when required.

Never use

CascadeType.ALL

without justification.

---

# Validation Rules

Use Jakarta Validation.

Examples

@NotNull

@NotBlank

@Email

@Size

@Pattern

Validation should match business rules.

---

# Date & Time Rules

Use

LocalDate

for dates.

Use

LocalTime

for time only.

Use

LocalDateTime

for timestamps.

Avoid java.util.Date.

---

# Enum Rules

Database ENUM columns must map to Java Enums.

Use

```java
@Enumerated(EnumType.STRING)
```

Never use ordinal enums.

---

# Naming Convention

Class

User

Department

AttendanceSession

Variables

camelCase

Database

snake_case

---

# Equals & HashCode

Do not manually implement

equals()

hashCode()

Use Lombok

```java
@EqualsAndHashCode(onlyExplicitlyIncluded = true)
```

when required.

---

# ToString

Avoid recursive relationships.

Use

```java
@ToString(exclude = {...})
```

when needed.

---

# JSON Serialization

Prevent infinite recursion.

Use

@JsonIgnore

or

@JsonManagedReference

@JsonBackReference

where appropriate.

---

# Entity Order

Generate entities in this sequence

1

User

↓

2

Department

↓

3

Course

↓

4

Section

↓

5

Semester

↓

6

AcademicYear

↓

7

AdminProfile

↓

8

Faculty

↓

9

Student

↓

10

StudentSemesterEnrollment

↓

11

Subject

↓

12

SubjectAllocation

↓

13

AttendanceSession

↓

14

AttendanceRecord

---

# Table Mapping

Every generated entity must exactly match

Database

scan2attend_db

Tables

users

departments

courses

sections

semesters

academic_years

admin_profiles

faculty

students

student_semester_enrollments

subjects

subject_allocations

attendance_sessions

attendance_records

---

# Business Rules

Entity classes should

NOT contain business logic.

Only represent database structure.

Business logic belongs inside

Service Layer.

---

# AI Generation Instructions

When generating entity classes

DO

✔ Follow the SQL schema exactly

✔ Preserve all foreign keys

✔ Preserve constraints

✔ Use proper Java naming

✔ Generate imports automatically

✔ Use constructor annotations

✔ Use Lombok

✔ Generate clean code

DO NOT

✘ Rename columns

✘ Rename tables

✘ Change relationships

✘ Add unnecessary helper methods

✘ Modify database schema

✘ Generate placeholder code

---

# Success Criteria

Every entity should

Compile successfully

Map correctly to MySQL

Support JPA repositories

Support REST APIs

Support DTO conversion

Be production-ready

Follow clean code principles

Remain consistent with all other generated entities.
