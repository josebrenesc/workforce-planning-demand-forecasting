"""
Demonstrates cleaning applied to the raw workforce-planning data.

Run from the project root:
    python python/clean_workforce_data.py
"""

from pathlib import Path
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
RAW = ROOT / "data" / "raw"
PROCESSED = ROOT / "data" / "processed"

intervals = pd.read_csv(RAW / "interval_demand.csv")
staffing = pd.read_csv(RAW / "staffing_requirements.csv")
attendance = pd.read_csv(RAW / "attendance.csv")

print(f"Raw interval rows: {len(intervals):,}")
print(f"Raw staffing rows: {len(staffing):,}")
print(f"Raw attendance rows: {len(attendance):,}")

intervals = intervals.drop_duplicates(subset=["interval_id"]).copy()
staffing = staffing.drop_duplicates(subset=["interval_id"]).copy()
attendance = attendance.drop_duplicates(subset=["attendance_id"]).copy()

for frame in [intervals, staffing, attendance]:
    frame["channel"] = frame["channel"].str.strip().str.title()

numeric_interval_columns = [
    "forecast_contacts",
    "actual_contacts",
    "answered_contacts",
    "abandoned_contacts",
    "service_level_pct",
]
for column in numeric_interval_columns:
    intervals[column] = pd.to_numeric(intervals[column], errors="coerce")

numeric_staffing_columns = [
    "required_staff",
    "scheduled_staff",
    "actual_staff",
    "staffing_gap",
    "shrinkage_rate",
    "occupancy_rate",
]
for column in numeric_staffing_columns:
    staffing[column] = pd.to_numeric(staffing[column], errors="coerce")

intervals = intervals[
    intervals["forecast_contacts"].ge(0)
    & intervals["actual_contacts"].ge(0)
    & intervals["service_level_pct"].between(0, 1)
]

staffing = staffing[
    staffing["required_staff"].ge(0)
    & staffing["scheduled_staff"].ge(0)
    & staffing["actual_staff"].ge(0)
    & staffing["shrinkage_rate"].between(0, 1)
    & staffing["occupancy_rate"].between(0, 1)
]

intervals.to_csv(PROCESSED / "interval_demand_clean_from_script.csv", index=False)
staffing.to_csv(PROCESSED / "staffing_requirements_clean_from_script.csv", index=False)
attendance.to_csv(PROCESSED / "attendance_clean_from_script.csv", index=False)

print(f"Clean interval rows: {len(intervals):,}")
print(f"Clean staffing rows: {len(staffing):,}")
print(f"Clean attendance rows: {len(attendance):,}")
