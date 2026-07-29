# fact_dynamic_loss

## Purpose

Stores monthly portfolio-level loss metrics for each securitisation pool.

## Primary Key

DynamicLossID

## Unique Constraint

PoolID + ReportDate

## Used By

- Dynamic Loss Dashboard
- Executive Dashboard
- Portfolio Monitoring
- Investor Reporting

## Columns

| Column | Description |
|---------|-------------|
| DynamicLossID | Unique record identifier |
| ReportDate | Reporting month |
| PoolID | Securitisation pool identifier |
| TotalLoans | Number of active loans |
| OutstandingBalance | Total outstanding balance |
| DefaultAmount | Total defaulted amount |
| RecoveryAmount | Total recovered amount |
| NetLossAmount | Outstanding loss after recoveries |
| LossRate | Percentage loss of portfolio |
| RecoveryRate | Percentage recovered |