/*
===============================================================================
File Name : 02_create_fact_auto_loans.sql
Project   : Banking Securitisation Risk Analytics Platform

Purpose:
Stores loan-level information for securitised auto loans.

Author    : Garvit Mehta
Version   : 2.0
===============================================================================
*/

USE securitisation_risk_assessment;

DROP TABLE IF EXISTS fact_auto_loans;

CREATE TABLE fact_auto_loans (

    -- -----------------------------------------------------------------------
    -- Primary Key
    -- -----------------------------------------------------------------------

    LoanID VARCHAR(30) NOT NULL,

    -- -----------------------------------------------------------------------
    -- Pool Information
    -- -----------------------------------------------------------------------

    PoolID VARCHAR(30) NOT NULL,
    BorrowerID VARCHAR(30) NOT NULL,

    ServicerID VARCHAR(30),
    ServicerName VARCHAR(100),

    -- -----------------------------------------------------------------------
    -- Loan Dates
    -- -----------------------------------------------------------------------

    OriginationDate DATE,
    CutoffDate DATE,
    MaturityDate DATE,

    -- -----------------------------------------------------------------------
    -- Loan Financials
    -- -----------------------------------------------------------------------

    OriginalLoanAmount DECIMAL(18,2),
    CurrentBalance DECIMAL(18,2),
    MonthlyEMI DECIMAL(18,2),

    InterestRate DECIMAL(6,3),

    RemainingTerm INT,

    -- -----------------------------------------------------------------------
    -- Credit Risk Metrics
    -- -----------------------------------------------------------------------

    LTV_Current DECIMAL(8,2),

    DTI_Ratio DECIMAL(8,2),

    CIBIL_Score_Current SMALLINT,

    DelinquencyDays INT,

    DelinquencyStatus VARCHAR(50),

    IFRS9_Stage VARCHAR(20),

    PD_Estimate DECIMAL(8,6),

    LGD_Estimate DECIMAL(8,6),

    EAD DECIMAL(18,2),

    ECL_Provision DECIMAL(18,2),

    -- -----------------------------------------------------------------------
    -- Borrower Information
    -- -----------------------------------------------------------------------

    AnnualIncome_INR DECIMAL(18,2),

    EmploymentType VARCHAR(50),

    BorrowerAge INT,

    Region VARCHAR(100),

    -- -----------------------------------------------------------------------
    -- Vehicle Information
    -- -----------------------------------------------------------------------

    VehicleMake VARCHAR(100),

    VehicleModel VARCHAR(100),

    VehicleType VARCHAR(50),

    OriginalVehicleValue DECIMAL(18,2),

    CurrentVehicleValue DECIMAL(18,2),

    -- -----------------------------------------------------------------------
    -- Loan Characteristics
    -- -----------------------------------------------------------------------

    OriginationChannel VARCHAR(100),

    LoanPurpose VARCHAR(100),

    -- -----------------------------------------------------------------------
    -- Default & Loss Information
    -- -----------------------------------------------------------------------

    IsDefaulted BOOLEAN,

    LossAmount DECIMAL(18,2),

    RecoveryAmount DECIMAL(18,2),

    NetLoss DECIMAL(18,2),

    -- -----------------------------------------------------------------------
    -- Loan Modification
    -- -----------------------------------------------------------------------

    IsModified BOOLEAN,

    ModificationType VARCHAR(100),

    -- -----------------------------------------------------------------------
    -- Prepayment
    -- -----------------------------------------------------------------------

    PrepaymentAmount DECIMAL(18,2),

    -- -----------------------------------------------------------------------
    -- Insurance
    -- -----------------------------------------------------------------------

    InsuranceType VARCHAR(50),

    HasInsurance BOOLEAN,

    --  -----------------------------------------------------------------------
    -- Audit Columns
    --  -----------------------------------------------------------------------

    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UpdatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    --  -----------------------------------------------------------------------
    -- Constraints
    --  -----------------------------------------------------------------------

    CONSTRAINT PK_fact_auto_loans
        PRIMARY KEY (LoanID)

)

ENGINE = InnoDB
DEFAULT CHARSET = utf8mb4
COLLATE = utf8mb4_unicode_ci;