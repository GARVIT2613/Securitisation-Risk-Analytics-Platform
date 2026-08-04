from pathlib import Path

import pandas as pd

from CONFIG.database_config import get_connection


PROJECT_ROOT = Path(__file__).resolve().parents[2]

CSV_FILE = (
    PROJECT_ROOT
    / "DATA"
    / "RAW"
    / "auto_loan_securitisation_data.csv"
)

print("=" * 60)
print("AUTO LOAN ETL")
print("=" * 60)

df = pd.read_csv(CSV_FILE)

print(f"\nRows Loaded : {len(df)}")
print(f"Columns : {len(df.columns)}")

print("\nCSV Columns\n")

for column in df.columns:

    print(column)