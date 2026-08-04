/*
===============================================================================
File Name : 03_create_fact_dpd_history.sql
Project   : Banking Securitisation Risk Analytics Platform

Purpose:
Stores monthly DPD history for each loan.
===============================================================================
*/

USE securitisation_risk_assessment;

DROP TABLE IF EXISTS fact_dpd_history;

CREATE TABLE fact_dpd_history (

    DPDHistoryID INT AUTO_INCREMENT,

    LoanID VARCHAR(30) NOT NULL,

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

    CONSTRAINT UQ_fact_dpd_history
        UNIQUE (LoanID, ReportDate),

    CONSTRAINT FK_fact_dpd_history
        FOREIGN KEY (LoanID)
        REFERENCES fact_auto_loans (LoanID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT

)

ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_unicode_ci;