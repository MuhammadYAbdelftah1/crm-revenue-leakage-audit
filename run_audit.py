"""Run the three leakage checks on the assumed sample with SQLite.

Usage: python3 run_audit.py [path/to/deals.csv] [YYYY-MM-DD]
Defaults: sample/deals_sample.csv, audit date 2026-12-18 (the sample's date).
Your export must use the audit field names from field-mapping.md.
"""
import csv
import sqlite3
import sys
from pathlib import Path

ROOT = Path(__file__).parent
csv_path = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / "sample" / "deals_sample.csv"
as_of = sys.argv[2] if len(sys.argv) > 2 else "2026-12-18"

rows = list(csv.DictReader(open(csv_path, encoding="utf-8")))
cols = list(rows[0].keys())
con = sqlite3.connect(":memory:")
types = {"amount": "REAL", "probability": "INTEGER"}
con.execute(
    f"CREATE TABLE deals ({', '.join(c + ' ' + types.get(c, 'TEXT') for c in cols)})"
)
con.executemany(
    f"INSERT INTO deals VALUES ({', '.join('?' * len(cols))})",
    [[r[c] or None for c in cols] for r in rows],
)

print(f"Audit date: {as_of} | deals loaded: {len(rows)}")
for name in ["01_no_next_step", "02_stale_deals", "03_aging_buckets"]:
    sql = (ROOT / "sql" / f"{name}.sql").read_text(encoding="utf-8")
    cur = con.execute(sql, {"as_of": as_of})
    out = cur.fetchall()
    print(f"\n== {name}: {len(out)} rows ==")
    for row in out[:5]:
        print(row)
    if len(out) > 5:
        print(f"... and {len(out) - 5} more")
