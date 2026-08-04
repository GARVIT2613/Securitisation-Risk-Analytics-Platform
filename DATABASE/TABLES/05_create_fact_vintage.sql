/*
===============================================================================
File Name : 05_create_fact_vintage.sql
Project   : Banking Securitisation Risk Analytics Platform

Purpose:
Stores vintage analysis metrics.
===============================================================================
*/

USE securitisation_risk_assessment;

DROP TABLE IF EXISTS fact_vintage;

CREATE TABLE fact_vintage (

    VintageID INT AUTO_INCREMENT,

    VintageStartDate DATE NOT NULL,

    OriginalLoanCount INT,

    OriginalPoolBalance DECIMAL(18,2),

    MonthsOnBook INT,

    CumulativeDefaults_Count INT,

    CumulativeDefaults_Balance DECIMAL(18,2),

    CumulativeGrossLoss DECIMAL(18,2),

    CumulativeRecoveries DECIMAL(18,2),

    CumulativeNetLoss DECIMAL(18,2),

    CumulativeNetLossRate DECIMAL(18,6),

    CumulativePrepayments DECIMAL(18,2),

    RemainingPoolBalance DECIMAL(18,2),

    PoolFactor DECIMAL(18,6),

    CurrentDelinq30Plus INT,

    MarginalLossRate DECIMAL(18,6),

    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UpdatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT PK_fact_vintage
        PRIMARY KEY (VintageID)

)

ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_unicode_ci;