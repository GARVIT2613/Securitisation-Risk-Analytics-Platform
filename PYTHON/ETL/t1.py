import pandas as pd
from pathlib import Path

PROJECT_ROOT = Path(__file__).resolve().parents[2]

CSV_FILE = (
    PROJECT_ROOT
    / "DATA"
    / "RAW"
    / "vintage_analysis.csv"
)

df = pd.read_csv(CSV_FILE)

print(df.columns.tolist())
print(f"Columns : {len(df.columns)}")
print(f"Rows : {len(df)}")