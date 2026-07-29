/*
===============================================================================
File Name : 03_create_fact_dpd_history.sql
Project   : Banking Securitisation Risk Assessment Platform

Purpose:
Stores the monthly delinquency (DPD) history for each loan.

Author    : Garvit Mehta
Version   : 1.0
===============================================================================
*/

USE securitisation_risk_assessment;

DROP TABLE IF EXISTS fact_dpd_history;

CREATE TABLE fact_dpd_history (

    DPDHistoryID INT AUTO_INCREMENT,

    LoanID VARCHAR(50) NOT NULL,

    ReportDate DATE NOT NULL,

    DaysPastDue INT NOT NULL DEFAULT 0,

    DPDBucket VARCHAR(20),

    PrincipalOutstanding DECIMAL(18,2),

    InterestOutstanding DECIMAL(18,2),

    TotalOutstanding DECIMAL(18,2),

    EMIAmount DECIMAL(18,2),

    EMIReceived DECIMAL(18,2),

    PaymentStatus VARCHAR(30),

    CollectionStatus VARCHAR(50),

    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UpdatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT PK_fact_dpd_history
        PRIMARY KEY (DPDHistoryID),

    CONSTRAINT FK_fact_dpd_history_Loan
        FOREIGN KEY (LoanID)
        REFERENCES fact_auto_loans(LoanID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT

)

ENGINE = InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_unicode_ci;
