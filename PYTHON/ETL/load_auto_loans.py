from pathlib import Path
import pandas as pd

from CONFIG.database_config import get_connection

# ==========================================================
# AUTO LOAN ETL
# ==========================================================

print("=" * 60)
print("AUTO LOAN ETL")
print("=" * 60)

# ==========================================================
# Project Paths
# ==========================================================

PROJECT_ROOT = Path(__file__).resolve().parents[2]

CSV_FILE = (
    PROJECT_ROOT
    / "DATA"
    / "RAW"
    / "auto_loan_securitisation_data.csv"
)

# ==========================================================
# Read CSV
# ==========================================================

df = pd.read_csv(CSV_FILE)

print(f"\nDataset Loaded Successfully")
print(f"Rows    : {len(df)}")
print(f"Columns : {len(df.columns)}")

# ==========================================================
# Keep Only Database Columns
# ==========================================================

database_columns = [

    "LoanID",
    "PoolID",
    "BorrowerID",
    "ServicerID",
    "ServicerName",

    "OriginationDate",
    "CutoffDate",
    "MaturityDate",

    "OriginalLoanAmount",
    "CurrentBalance",
    "MonthlyEMI",
    "InterestRate",
    "RemainingTerm",

    "LTV_Current",
    "DTI_Ratio",
    "CIBIL_Score_Current",

    "DelinquencyDays",
    "DelinquencyStatus",

    "IFRS9_Stage",

    "PD_Estimate",
    "LGD_Estimate",
    "EAD",
    "ECL_Provision",

    "AnnualIncome_INR",
    "EmploymentType",
    "BorrowerAge",
    "Region",

    "VehicleMake",
    "VehicleModel",
    "VehicleType",
    "OriginalVehicleValue",
    "CurrentVehicleValue",

    "OriginationChannel",
    "LoanPurpose",

    "IsDefaulted",

    "LossAmount",
    "RecoveryAmount",
    "NetLoss",

    "IsModified",
    "ModificationType",

    "PrepaymentAmount",

    "InsuranceType",

    "HasInsurance"

]

df = df[database_columns]

print(f"\nColumns Selected : {len(df.columns)}")

# ==========================================================
# Convert NaN → None
# ==========================================================

df = df.where(pd.notnull(df), None)

# ==========================================================
# Connect Database
# ==========================================================

connection = get_connection()
cursor = connection.cursor()

# ==========================================================
# SQL INSERT
# ==========================================================

sql = """
INSERT INTO fact_auto_loans (

LoanID,
PoolID,
BorrowerID,
ServicerID,
ServicerName,
OriginationDate,
CutoffDate,
MaturityDate,
OriginalLoanAmount,
CurrentBalance,
MonthlyEMI,
InterestRate,
RemainingTerm,
LTV_Current,
DTI_Ratio,
CIBIL_Score_Current,
DelinquencyDays,
DelinquencyStatus,
IFRS9_Stage,
PD_Estimate,
LGD_Estimate,
EAD,
ECL_Provision,
AnnualIncome_INR,
EmploymentType,
BorrowerAge,
Region,
VehicleMake,
VehicleModel,
VehicleType,
OriginalVehicleValue,
CurrentVehicleValue,
OriginationChannel,
LoanPurpose,
IsDefaulted,
LossAmount,
RecoveryAmount,
NetLoss,
IsModified,
ModificationType,
PrepaymentAmount,
InsuranceType,
HasInsurance

)

VALUES (

%s,%s,%s,%s,%s,
%s,%s,%s,%s,%s,
%s,%s,%s,%s,%s,
%s,%s,%s,%s,%s,
%s,%s,%s,%s,%s,
%s,%s,%s,%s,%s,
%s,%s,%s,%s,%s,
%s,%s,%s,%s,%s,
%s,%s,%s

)
"""

# ==========================================================
# Verify Column Count
# ==========================================================

print("\nVerification")
print("-" * 30)
print("CSV Columns Selected :", len(df.columns))
print("SQL Placeholders     :", sql.count("%s"))

# ==========================================================
# Insert Data
# ==========================================================

records = df.values.tolist()

try:

    cursor.executemany(sql, records)

    connection.commit()

    print("\n" + "=" * 60)
    print("AUTO LOAN ETL COMPLETED SUCCESSFULLY")
    print("=" * 60)

    print(f"Rows Inserted : {cursor.rowcount}")

except Exception as e:

    connection.rollback()

    print("\nETL Failed")
    print(e)

finally:

    cursor.close()
    connection.close()