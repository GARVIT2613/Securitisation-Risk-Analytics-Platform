/*
===============================================================================
File Name : 01_create_database.sql
Project   : Banking Securitisation Risk Analytics Platform

Purpose:
Creates the project database.

Author    : Garvit Mehta
Version   : 3.0
===============================================================================
*/

-- Drop database if it already exists
DROP DATABASE IF EXISTS securitisation_risk_assessment;

-- Create database
CREATE DATABASE securitisation_risk_assessment
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

-- Select the database
USE securitisation_risk_assessment;

-- Verify the active database
SELECT DATABASE() AS ActiveDatabase;