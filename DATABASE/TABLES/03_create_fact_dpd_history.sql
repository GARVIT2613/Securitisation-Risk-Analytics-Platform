/*
===============================================================================
File Name : 03_create_fact_dpd_history.sql
Project   : Banking Securitisation Risk Analytics Platform

Purpose:
Stores monthly Days Past Due (DPD) history for each securitised loan.
===============================================================================
*/

USE securitisation_risk_assessment;

DROP TABLE IF EXISTS fact_dpd_history;

CREATE TABLE fact_dpd_history (

    DPDHistoryID INT AUTO_INCREMENT,

    LoanID VARCHAR(30) NOT NULL,

    PoolID VARCHAR(30),

    SnapshotDate DATE NOT NULL,

    DPD_Days INT NOT NULL,

    DPD_Bucket VARCHAR(20),

    DPD_Bucket_Prior VARCHAR(20),

    CurrentBalance DECIMAL(18,2),

    AmountOverdue DECIMAL(18,2),

    EMIsOverdue INT,

    LastPaymentDate DATE,

    LastPaymentAmount DECIMAL(18,2),

    CureFlag BOOLEAN,

    RollFlag BOOLEAN,

    RepossessionFlag BOOLEAN,

    WriteOffFlag BOOLEAN,

    RBI_SMA_Class VARCHAR(20),

    ConsecutiveMonthsDelinquent INT,

    TransitionType VARCHAR(50),

    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UpdatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT PK_fact_dpd_history
        PRIMARY KEY (DPDHistoryID),

    CONSTRAINT FK_fact_dpd_history
        FOREIGN KEY (LoanID)
        REFERENCES fact_auto_loans(LoanID)

)

ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_unicode_ci;