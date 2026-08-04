from pathlib import Path
import pandas as pd

from CONFIG.database_config import get_connection

# ==========================================================
# DPD HISTORY ETL
# ==========================================================

print("=" * 60)
print("DPD HISTORY ETL")
print("=" * 60)

# ==========================================================
# Project Path
# ==========================================================

PROJECT_ROOT = Path(__file__).resolve().parents[2]

CSV_FILE = (
    PROJECT_ROOT
    / "DATA"
    / "RAW"
    / "dpd_history.csv"
)

# ==========================================================
# Read CSV
# ==========================================================

df = pd.read_csv(CSV_FILE)

print(f"\nDataset Loaded Successfully")
print(f"Rows    : {len(df)}")
print(f"Columns : {len(df.columns)}")

print("RollFlag Values:")
print(df["RollFlag"].unique())

print("\nCureFlag Values:")
print(df["CureFlag"].unique())

print("\nRepossessionFlag Values:")
print(df["RepossessionFlag"].unique())

print("\nWriteOffFlag Values:")
print(df["WriteOffFlag"].unique())
# ==========================================================
# Keep Database Columns
# ==========================================================

database_columns = [

    "LoanID",
    "PoolID",
    "SnapshotDate",
    "DPD_Days",
    "DPD_Bucket",
    "DPD_Bucket_Prior",
    "CurrentBalance",
    "AmountOverdue",
    "EMIsOverdue",
    "LastPaymentDate",
    "LastPaymentAmount",
    "CureFlag",
    "RollFlag",
    "RepossessionFlag",
    "WriteOffFlag",
    "RBI_SMA_Class",
    "ConsecutiveMonthsDelinquent",
    "TransitionType"

]

df = df[database_columns]

# ==========================================================
# Replace NaN
# ==========================================================

df = df.where(pd.notnull(df), None)

# ==========================================================
# Database Connection
# ==========================================================

connection = get_connection()

cursor = connection.cursor()

# ==========================================================
# SQL INSERT
# ==========================================================

sql = """
INSERT INTO fact_dpd_history(

LoanID,
PoolID,
SnapshotDate,
DPD_Days,
DPD_Bucket,
DPD_Bucket_Prior,
CurrentBalance,
AmountOverdue,
EMIsOverdue,
LastPaymentDate,
LastPaymentAmount,
CureFlag,
RollFlag,
RepossessionFlag,
WriteOffFlag,
RBI_SMA_Class,
ConsecutiveMonthsDelinquent,
TransitionType

)

VALUES(

%s,%s,%s,%s,%s,%s,%s,%s,%s,
%s,%s,%s,%s,%s,%s,%s,%s,%s

)
"""

print("\nVerification")
print("-" * 30)
print("CSV Columns :", len(df.columns))
print("SQL Values  :", sql.count("%s"))
# ---------------------------------------------------------
# Convert date columns
# ---------------------------------------------------------

df["SnapshotDate"] = pd.to_datetime(
    df["SnapshotDate"], errors="coerce"
).dt.date

df["LastPaymentDate"] = pd.to_datetime(
    df["LastPaymentDate"], errors="coerce"
).dt.date
records = df.values.tolist()

try:

    cursor.executemany(sql, records)

    connection.commit()

    print("\n" + "=" * 60)
    print("DPD HISTORY LOADED SUCCESSFULLY")
    print("=" * 60)

    print(f"Rows Inserted : {cursor.rowcount}")

except Exception as e:

    connection.rollback()

    print(e)

finally:

    cursor.close()

    connection.close()