/*
===============================================================================
File Name : 02_create_fact_auto_loans.sql
Project   : Banking Securitisation Risk Assessment Platform

Purpose:
Creates the primary loan fact table.

Author    : Garvit Mehta
Version   : 1.0
===============================================================================
*/

USE securitisation_risk_assessment;

DROP TABLE IF EXISTS fact_auto_loans;

CREATE TABLE fact_auto_loans (

    -- Primary Key
    LoanID VARCHAR(50) NOT NULL,

    -- Portfolio Information
    PoolID VARCHAR(50) NOT NULL,
    BorrowerID VARCHAR(50) NOT NULL,
    ServicerID VARCHAR(50),
    ServicerName VARCHAR(100),

    -- Loan Information
    OriginationDate DATE NOT NULL,
    CutoffDate DATE NOT NULL,
    MaturityDate DATE,

    OriginalLoanAmount DECIMAL(18,2) NOT NULL,
    CurrentBalance DECIMAL(18,2) NOT NULL,
    MonthlyEMI DECIMAL(18,2),

    InterestRate DECIMAL(5,2),

    RemainingTerm INT,

    -- Risk Metrics
    LTV DECIMAL(5,2),
    DTI DECIMAL(5,2),

    CIBILScore SMALLINT,

    DelinquencyDays INT DEFAULT 0,

    DelinquencyStatus VARCHAR(50),

    IFRS9Stage VARCHAR(20),

    PD DECIMAL(6,4),

    LGD DECIMAL(6,4),

    EAD DECIMAL(18,2),

    ECL DECIMAL(18,2),

    RecoveryRate DECIMAL(5,2),

    -- Borrower Information
    AnnualIncome DECIMAL(18,2),

    EmploymentType VARCHAR(50),

    -- Location
    State VARCHAR(50),

    City VARCHAR(50),

    -- Vehicle Details
    VehicleManufacturer VARCHAR(100),

    VehicleType VARCHAR(50),

    FuelType VARCHAR(50),

    CurrentVehicleValue DECIMAL(18,2),

    -- Loan Status
    LoanStatus VARCHAR(50) NOT NULL,

    -- Audit Columns
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UpdatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT PK_fact_auto_loans
        PRIMARY KEY (LoanID)

);
