# SCAN2ATTEND — Role-Based QR Code Attendance Management System

**SCAN2ATTEND** is a modern, full-stack, role-based attendance management system engineered for educational institutions. It replaces time-consuming manual roll calls with dynamic, time-limited QR codes scanned directly through a cross-platform mobile application, preventing proxy attendance and ensuring real-time, accurate attendance tracking.

---

## Table of Contents

- [Key Objectives](#key-objectives)
- [System Architecture](#system-architecture)
- [Role-Based Modules](#role-based-modules)
- [Technology Stack](#technology-stack)
- [Project Directory Structure](#project-directory-structure)
- [Prerequisites](#prerequisites)
- [Database Setup](#database-setup)
- [Backend Setup (Spring Boot)](#backend-setup-spring-boot)
- [Frontend Setup (Flutter Mobile)](#frontend-setup-flutter-mobile)
- [Running the Complete System](#running-the-complete-system)
- [Important Security & Configuration Notes](#important-security--configuration-notes)

---

## Key Objectives

- **Automated Attendance Recording**: Enable faculty to launch dynamic, time-bounded QR attendance sessions in seconds.
- **Proxy Prevention**: Dynamically generated QR codes expire automatically upon session completion.
- **Role-Based Authorization**: Granular permissions and dedicated dashboards for Administrators, Faculty, and Students.
- **Attendance Analytics & Health**: Real-time attendance percentages, threshold indicators, and student attendance logs.
- **Enterprise Institutional Management**: Comprehensive management of departments, courses, academic years, semesters, subjects, and faculty subject allocations.

---

## System Architecture

The project follows a clean **Three-Tier Architecture**:

```
+-------------------------------------------------------------+
|                     Presentation Layer                      |
|             Flutter Mobile App (Android / iOS)              |
|   Riverpod State Management • Dio HTTP Client • Mobile Scanner |
+-------------------------------------------------------------+
                              │
                    HTTPS / REST API (JWT)
                              │
                              ▼
+-------------------------------------------------------------+
|                     Application Layer                       |
|                   Spring Boot REST API                      |
|   Spring Security • Stateless JWT • Jakarta Validation • JPA  |
+-------------------------------------------------------------+
                              │
                         JPA / JDBC
                              │
                              ▼
+-------------------------------------------------------------+
|                         Data Layer                          |
|                       MySQL Database                        |
|  Normalized relational schema with foreign key constraints  |
+-------------------------------------------------------------+
```

---

## Role-Based Modules

### 1. Administrator (`ADMIN`)
- **Academic Hierarchy**: Manage departments, courses, academic years, and semesters.
- **User Management**: Register, update, and manage faculty and student profiles.
- **Subject Allocation**: Allocate subjects and sections to faculty members.
- **System Settings & Reports**: Configure attendance thresholds and view institution-wide metrics.

### 2. Faculty (`FACULTY`)
- **Dashboard & Schedule**: Real-time overview of assigned subjects and daily schedules.
- **QR Session Generation**: Generate dynamic, time-limited QR codes for classroom attendance.
- **Manual Overrides**: Mark attendance manually for students facing device issues.
- **Attendance History**: View session-wise attendance statistics and student attendance lists.

### 3. Student (`STUDENT`)
- **Dashboard & Health Indicator**: View overall attendance percentage with critical/warning/safe status badges.
- **Live QR Scanner**: Native camera-based QR code scanner with hardware acceleration and instant attendance feedback.
- **Attendance History**: Filterable list of marked and missed classes by subject and date.
- **Profile & Schedules**: Check enrolled courses and timetable schedules.

---

## Technology Stack

### Mobile Frontend (`scan2attend_flutter`)
- **Framework**: Flutter 3 (Dart 3)
- **State Management**: Riverpod (`flutter_riverpod`, code generation)
- **Networking**: Dio with custom interceptors (JWT attachment, auto logout on 401, error handling)
- **QR Code Scanning**: `mobile_scanner` (Google ML Kit with custom ProGuard keep rules)
- **QR Code Generation**: `qr_flutter`
- **Secure Storage**: `flutter_secure_storage`
- **UI/UX**: Custom design token system (Dark Theme, typography, elevations, spacing)

### Backend API (`scan2attend-backend`)
- **Framework**: Spring Boot 3.3.x (Java 17 / 21)
- **Security**: Spring Security 6 with stateless JWT authentication
- **Password Hashing**: BCrypt (`PasswordEncoder`)
- **Persistence**: Spring Data JPA / Hibernate
- **Database Driver**: MySQL Connector/J
- **Build Tool**: Apache Maven (wrapper included)

### Database (`database`)
- **Engine**: MySQL 8.0+
- **Schema**: Normalized relational schema with foreign key cascades and indexed lookup columns.

---

## Project Directory Structure

```text
SCAN2ATTEND/
├── .github/                      # CI/CD workflows and modernization tools
├── database/                     # MySQL migration scripts
│   ├── 01_schema.sql             # Database schema initialization
│   ├── 02_tables.sql             # Table definitions
│   ├── 03_constraints.sql        # Foreign key constraints
│   ├── 04_indexes.sql            # Performance indexes
│   └── 05_sample_data.sql        # Demo seed data
├── docs/                         # Architecture, API design, and PRD specifications
├── scan2attend-backend/          # Spring Boot REST API
│   ├── pom.xml                   # Maven dependencies
│   ├── mvnw / mvnw.cmd           # Maven wrapper scripts
│   └── src/                      # Java source code and resources
│       └── main/resources/
│           ├── application.properties
│           └── application-example.properties
├── scan2attend_flutter/          # Flutter mobile application
│   ├── pubspec.yaml              # Flutter dependencies
│   ├── android/                  # Android native project and Gradle files
│   ├── ios/                      # iOS native workspace
│   ├── assets/                   # App icons and imagery
│   └── lib/                      # Clean Architecture Flutter source code
├── .env.example                  # Environment template
├── .gitignore                    # Comprehensive repository gitignore
└── README.md                     # Project documentation
```

---

## Prerequisites

Ensure you have the following installed on your development machine:

- **JDK**: Java Development Kit 17 or 21
- **Flutter SDK**: Version 3.24+ (Dart 3.5+)
- **Android SDK**: API 34+ (Build-Tools 34.0.0+)
- **Database**: MySQL Server 8.0+
- **Build Tools**: Maven 3.8+ (or use the included `./mvnw`)

---

## Database Setup

1. Start your local MySQL service.
2. Execute the database initialization scripts in sequence using the MySQL CLI or MySQL Workbench:

```bash
mysql -u root -p < database/01_schema.sql
mysql -u root -p scan2attend_db < database/02_tables.sql
mysql -u root -p scan2attend_db < database/03_constraints.sql
mysql -u root -p scan2attend_db < database/04_indexes.sql
mysql -u root -p scan2attend_db < database/05_sample_data.sql
```

*(Note: `05_sample_data.sql` inserts sample academic structures and test accounts with the default password `password`.)*

---

## Backend Setup (Spring Boot)

1. Navigate to the backend directory:
   ```bash
   cd scan2attend-backend
   ```

2. Configure environment credentials:
   - Provide your database password and JWT secret via environment variables or verify `src/main/resources/application.properties`.
   - A sanitized template is available at `src/main/resources/application-example.properties`.

3. Build and test the backend:
   ```bash
   # Windows
   .\mvnw.cmd clean test

   # Linux / macOS
   ./mvnw clean test
   ```

4. Run the backend server:
   ```bash
   # Windows
   .\mvnw.cmd spring-boot:run

   # Linux / macOS
   ./mvnw spring-boot:run
   ```
   The backend will start on `http://localhost:8080`.

---

## Frontend Setup (Flutter Mobile)

1. Navigate to the Flutter directory:
   ```bash
   cd scan2attend_flutter
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run analysis and tests:
   ```bash
   flutter analyze
   flutter test
   ```

4. Run the application:
   - To connect to a local development machine or emulator:
     ```bash
     flutter run --dart-define=API_BASE_URL=http://<YOUR_LOCAL_IP>:8080
     ```
   - If testing on a physical Android device over ADB reverse proxy:
     ```bash
     adb reverse tcp:8080 tcp:8080
     flutter run --dart-define=API_BASE_URL=http://localhost:8080
     ```

5. Building a release APK:
   - Ensure `scan2attend_flutter/android/key.properties` is configured based on `key.properties.example`.
   - Run:
     ```bash
     flutter build apk --release
     ```

---

## Running the Complete System

1. **Database**: MySQL running on port `3306` with `scan2attend_db` loaded.
2. **Backend**: Spring Boot active at `http://localhost:8080`.
3. **Frontend**: Flutter running on an Android/iOS emulator or connected physical device.
4. **Login**:
   - **Admin**: `admin@college.edu` / `password`
   - **Faculty**: `ragu_fac@college.edu` / `password`
   - **Student**: `divs_stu@college.edu` / `password`

---

## Important Security & Configuration Notes

- **Never Commit Secrets**: Release keystores (`*.jks`, `*.keystore`), `key.properties`, and production database passwords are automatically excluded by `.gitignore`.
- **JWT Secret**: Use a cryptographically strong 256-bit hexadecimal string for production JWT signing. Set `JWT_SECRET` in production environment variables.
- **CORS & Network Security**: In production environments, restrict CORS allowed origins in `SecurityConfig.java` to verified domains.
