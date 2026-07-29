/*
===============================================================================
File Name : 04_create_fact_dynamic_loss.sql
Project   : Banking Securitisation Risk Assessment Platform

Purpose:
Stores monthly portfolio-level loss metrics.

Author    : Garvit Mehta
Version   : 1.0
===============================================================================
*/

USE securitisation_risk_assessment;

DROP TABLE IF EXISTS fact_dynamic_loss;

CREATE TABLE fact_dynamic_loss (

    DynamicLossID INT AUTO_INCREMENT,

    ReportDate DATE NOT NULL,

    PoolID VARCHAR(50) NOT NULL,

    TotalLoans INT NOT NULL,

    OutstandingBalance DECIMAL(18,2) NOT NULL,

    DefaultAmount DECIMAL(18,2) DEFAULT 0,

    RecoveryAmount DECIMAL(18,2) DEFAULT 0,

    NetLossAmount DECIMAL(18,2) DEFAULT 0,

    LossRate DECIMAL(6,2),

    RecoveryRate DECIMAL(6,2),

    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UpdatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT PK_fact_dynamic_loss
        PRIMARY KEY (DynamicLossID),

    CONSTRAINT UQ_dynamic_loss
        UNIQUE (PoolID, ReportDate)

)

ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_unicode_ci;