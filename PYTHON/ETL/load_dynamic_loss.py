from pathlib import Path
import pandas as pd
import traceback

from CONFIG.database_config import get_connection

# ==========================================================
# DYNAMIC LOSS ETL
# ==========================================================

print("=" * 60)
print("DYNAMIC LOSS ETL")
print("=" * 60)

# ==========================================================
# Project Path
# ==========================================================

PROJECT_ROOT = Path(__file__).resolve().parents[2]

CSV_FILE = (
    PROJECT_ROOT
    / "DATA"
    / "RAW"
    / "dynamic_loss.csv"
)

# ==========================================================
# Read CSV
# ==========================================================

try:
    df = pd.read_csv(CSV_FILE)

    print("\nDataset Loaded Successfully")
    print(f"Rows    : {len(df)}")
    print(f"Columns : {len(df.columns)}")

except Exception:
    print("\nFailed to read CSV.")
    traceback.print_exc()
    raise SystemExit()

# ==========================================================
# Keep Required Columns
# ==========================================================

database_columns = [

    "ReportingDate",
    "BOP_LoanCount",
    "BOP_Balance",
    "NewDefaults_Count",
    "NewDefaults_Balance",
    "GrossLoss_ThisMonth",
    "Recoveries_ThisMonth",
    "NetLoss_ThisMonth",
    "Prepayments_ThisMonth",
    "ScheduledAmort",
    "EOP_Balance",
    "EOP_LoanCount",
    "CollectionsTotal",
    "BillingAmount",
    "CollectionEfficiency",
    "MonthlyDefaultRate",
    "MonthlyNetLossRate",
    "SMM",
    "CPR_Annualised",
    "ExcessSpread_Monthly"

]

missing_columns = [col for col in database_columns if col not in df.columns]

if missing_columns:
    print("\nThe following required columns are missing from the CSV:")
    print(missing_columns)
    raise SystemExit()

df = df[database_columns]

# ==========================================================
# Convert Date
# ==========================================================

df["ReportingDate"] = pd.to_datetime(
    df["ReportingDate"],
    errors="coerce"
).dt.date

# ==========================================================
# Replace NaN with None
# ==========================================================

df = df.where(pd.notnull(df), None)

# ==========================================================
# Connect Database
# ==========================================================

try:

    connection = get_connection()
    cursor = connection.cursor()

    print("\nConnected to MySQL Successfully")

except Exception:

    print("\nDatabase Connection Failed")
    traceback.print_exc()
    raise SystemExit()

# ==========================================================
# SQL INSERT
# ==========================================================

sql = """
INSERT INTO fact_dynamic_loss
(
    ReportingDate,
    BOP_LoanCount,
    BOP_Balance,
    NewDefaults_Count,
    NewDefaults_Balance,
    GrossLoss_ThisMonth,
    Recoveries_ThisMonth,
    NetLoss_ThisMonth,
    Prepayments_ThisMonth,
    ScheduledAmort,
    EOP_Balance,
    EOP_LoanCount,
    CollectionsTotal,
    BillingAmount,
    CollectionEfficiency,
    MonthlyDefaultRate,
    MonthlyNetLossRate,
    SMM,
    CPR_Annualised,
    ExcessSpread_Monthly
)
VALUES
(
    %s,%s,%s,%s,%s,
    %s,%s,%s,%s,%s,
    %s,%s,%s,%s,%s,
    %s,%s,%s,%s,%s
)
"""

# ==========================================================
# Verification
# ==========================================================

print("\nVerification")
print("-" * 40)
print("CSV Columns          :", len(df.columns))
print("SQL Placeholders     :", sql.count("%s"))

records = df.values.tolist()

print("Records to Insert    :", len(records))

# ==========================================================
# Load Data
# ==========================================================

try:

    cursor.executemany(sql, records)

    connection.commit()

    print("\n" + "=" * 60)
    print("DYNAMIC LOSS DATA LOADED SUCCESSFULLY")
    print("=" * 60)

    print(f"Rows Inserted : {cursor.rowcount}")

except Exception:

    connection.rollback()

    print("\nETL FAILED")
    traceback.print_exc()

finally:

    cursor.close()
    connection.close()

    print("\nDatabase Connection Closed")