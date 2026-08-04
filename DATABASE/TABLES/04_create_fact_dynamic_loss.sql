/*
===============================================================================
File Name : 04_create_fact_dynamic_loss.sql
Project   : Banking Securitisation Risk Analytics Platform

Purpose:
Stores monthly portfolio loss and performance metrics.
===============================================================================
*/

USE securitisation_risk_assessment;

DROP TABLE IF EXISTS fact_dynamic_loss;

CREATE TABLE fact_dynamic_loss (

    DynamicLossID INT AUTO_INCREMENT,

    ReportingDate DATE NOT NULL,

    BOP_LoanCount INT,

    BOP_Balance DECIMAL(18,2),

    NewDefaults_Count INT,

    NewDefaults_Balance DECIMAL(18,2),

    GrossLoss_ThisMonth DECIMAL(18,2),

    Recoveries_ThisMonth DECIMAL(18,2),

    NetLoss_ThisMonth DECIMAL(18,2),

    Prepayments_ThisMonth DECIMAL(18,2),

    ScheduledAmort DECIMAL(18,2),

    EOP_Balance DECIMAL(18,2),

    EOP_LoanCount INT,

    CollectionsTotal DECIMAL(18,2),

    BillingAmount DECIMAL(18,2),

    CollectionEfficiency DECIMAL(8,4),

    MonthlyDefaultRate DECIMAL(8,4),

    MonthlyNetLossRate DECIMAL(8,4),

    SMM DECIMAL(8,4),

    CPR_Annualised DECIMAL(8,4),

    ExcessSpread_Monthly DECIMAL(8,4),

    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UpdatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT PK_fact_dynamic_loss
        PRIMARY KEY (DynamicLossID),

    CONSTRAINT UQ_dynamic_loss
        UNIQUE (ReportingDate)

)

ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_unicode_ci;