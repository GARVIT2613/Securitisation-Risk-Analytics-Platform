# fact_dpd_history

## Purpose

Stores the monthly repayment and delinquency history of each loan.

## Primary Key

DPDHistoryID

## Foreign Key

LoanID → fact_auto_loans(LoanID)

## Used By

- DPD Dashboard
- Roll Rate Analysis
- IFRS 9 Dashboard
- Collection Performance Analysis

## Columns

| Column | Description |
|----------|-------------|
| DPDHistoryID | Unique identifier for each DPD record |
| LoanID | Loan identifier |
| ReportDate | Monthly reporting date |
| DaysPastDue | Number of days the EMI is overdue |
| DPDBucket | Delinquency bucket |
| PrincipalOutstanding | Outstanding principal amount |
| InterestOutstanding | Outstanding interest amount |
| TotalOutstanding | Total outstanding amount |
| EMIAmount | Scheduled EMI |
| EMIReceived | EMI actually received |
| PaymentStatus | Payment status |
| CollectionStatus | Collection status |