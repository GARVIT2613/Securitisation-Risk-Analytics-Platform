from pathlib import Path
import traceback
import pandas as pd

from CONFIG.database_config import get_connection

print("=" * 60)
print("VINTAGE ETL")
print("=" * 60)

# ----------------------------------------------------
# Project Path
# ----------------------------------------------------

PROJECT_ROOT = Path(__file__).resolve().parents[2]

CSV_FILE = (
    PROJECT_ROOT
    / "DATA"
    / "RAW"
    / "vintage_analysis.csv"
)

# ----------------------------------------------------
# Read CSV
# ----------------------------------------------------

try:

    df = pd.read_csv(CSV_FILE)

    print(f"Rows    : {len(df)}")
    print(f"Columns : {len(df.columns)}")

except Exception:

    traceback.print_exc()
    raise SystemExit()

# ----------------------------------------------------
# Select Required Columns
# ----------------------------------------------------

database_columns = [

    "VintageStartDate",
    "OriginalLoanCount",
    "OriginalPoolBalance",
    "MonthsOnBook",
    "CumulativeDefaults_Count",
    "CumulativeDefaults_Balance",
    "CumulativeGrossLoss",
    "CumulativeRecoveries",
    "CumulativeNetLoss",
    "CumulativeNetLossRate",
    "CumulativePrepayments",
    "RemainingPoolBalance",
    "PoolFactor",
    "CurrentDelinq30Plus",
    "MarginalLossRate"

]

df = df[database_columns]

# ----------------------------------------------------
# Date Conversion
# ----------------------------------------------------

df["VintageStartDate"] = pd.to_datetime(
    df["VintageStartDate"],
    errors="coerce"
).dt.date

# ----------------------------------------------------
# Replace NaN
# ----------------------------------------------------

df = df.where(pd.notnull(df), None)

# ----------------------------------------------------
# Connect
# ----------------------------------------------------

connection = get_connection()

cursor = connection.cursor()

# ----------------------------------------------------
# SQL
# ----------------------------------------------------

sql = """
INSERT INTO fact_vintage
(
VintageStartDate,
OriginalLoanCount,
OriginalPoolBalance,
MonthsOnBook,
CumulativeDefaults_Count,
CumulativeDefaults_Balance,
CumulativeGrossLoss,
CumulativeRecoveries,
CumulativeNetLoss,
CumulativeNetLossRate,
CumulativePrepayments,
RemainingPoolBalance,
PoolFactor,
CurrentDelinq30Plus,
MarginalLossRate
)
VALUES
(
%s,%s,%s,%s,%s,
%s,%s,%s,%s,%s,
%s,%s,%s,%s,%s
)
"""

records = df.values.tolist()

print()

print("CSV Columns :", len(df.columns))

print("SQL Values  :", sql.count("%s"))

try:

    cursor.executemany(sql, records)

    connection.commit()

    print()

    print("=" * 60)

    print("VINTAGE DATA LOADED SUCCESSFULLY")

    print("=" * 60)

    print()

    print(f"Rows Inserted : {cursor.rowcount}")

except Exception:

    connection.rollback()

    traceback.print_exc()

finally:

    cursor.close()

    connection.close()