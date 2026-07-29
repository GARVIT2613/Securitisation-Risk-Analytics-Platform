# fact_auto_loans

## Purpose

Stores one record for every loan in the securitised portfolio.

## Primary Key

LoanID

## Used By

- Python ETL
- IFRS9 Engine
- Stress Testing
- Power BI
- AI Risk Assistant

## Columns

| Column | Data Type | Description |
|---------|-----------|-------------|

## Table Grain

One record represents one loan at one reporting CutoffDate.

Primary Key

LoanID + CutoffDate