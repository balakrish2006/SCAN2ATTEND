-- ============================================================================
-- Project: SCAN2ATTEND - QR-Based Attendance Management System
-- Script: 01_schema.sql
-- Description: Creates the database schema with utf8mb4 encoding and collation.
-- Author: Senior Database Architect
-- ============================================================================

-- Create the database if it doesn't already exist
CREATE DATABASE IF NOT EXISTS scan2attend_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

-- Select the database for subsequent operations
USE scan2attend_db;
