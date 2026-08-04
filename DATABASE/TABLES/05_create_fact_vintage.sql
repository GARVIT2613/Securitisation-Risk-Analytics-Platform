/*
===============================================================================
File Name : 05_create_fact_vintage.sql
Project   : Banking Securitisation Risk Assessment Platform

Purpose:
Stores monthly vintage (cohort) performance metrics for loan portfolios.

Author    : Garvit Mehta
Version   : 1.0
===============================================================================
*/

USE securitisation_risk_assessment;

DROP TABLE IF EXISTS fact_vintage;

CREATE TABLE fact_vintage (

    VintageID INT AUTO_INCREMENT,

    VintageMonth DATE NOT NULL,

    ReportDate DATE NOT NULL,

    MonthsOnBook INT NOT NULL,

    PoolID VARCHAR(50) NOT NULL,

    TotalLoans INT NOT NULL,

    OutstandingBalance DECIMAL(18,2) NOT NULL,

    DefaultAmount DECIMAL(18,2) DEFAULT 0,

    RecoveryAmount DECIMAL(18,2) DEFAULT 0,

    CumulativeLoss DECIMAL(18,2) DEFAULT 0,

    DefaultRate DECIMAL(6,2),

    RecoveryRate DECIMAL(6,2),

    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UpdatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT PK_fact_vintage
        PRIMARY KEY (VintageID),

    CONSTRAINT UQ_fact_vintage
        UNIQUE (PoolID, VintageMonth, ReportDate)

)

ENGINE = InnoDB
DEFAULT CHARSET = utf8mb4
COLLATE = utf8mb4_unicode_ci;
