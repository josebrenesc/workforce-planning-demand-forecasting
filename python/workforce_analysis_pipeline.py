"""
Reproducible workforce planning and demand forecasting analysis.

Run from the project root:
    python python/workforce_analysis_pipeline.py
"""

from pathlib import Path
import sqlite3
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data" / "processed"

intervals = pd.read_csv(
    DATA / "interval_demand_clean.csv",
    parse_dates=["interval_date"],
)
staffing = pd.read_csv(
    DATA / "staffing_requirements_clean.csv",
    parse_dates=["interval_date"],
)
attendance = pd.read_csv(
    DATA / "attendance_clean.csv",
    parse_dates=["attendance_date"],
)

assert intervals["interval_id"].is_unique
assert staffing["interval_id"].is_unique
assert attendance["attendance_id"].is_unique

merged = intervals.merge(
    staffing,
    on=["interval_id", "interval_date", "interval_start", "channel"],
    validate="one_to_one",
)

wape = (
    (merged["actual_contacts"] - merged["forecast_contacts"]).abs().sum()
    / merged["actual_contacts"].sum()
)
weighted_service_level = (
    (merged["service_level_pct"] * merged["actual_contacts"]).sum()
    / merged["actual_contacts"].sum()
)
adherence = attendance["schedule_adherence_pct"].mean()
absence_rate = (
    attendance["absent_minutes"].sum()
    / attendance["scheduled_minutes"].sum()
)

print(f"Actual contacts: {merged['actual_contacts'].sum():,}")
print(f"WAPE: {wape:.2%}")
print(f"Weighted service level: {weighted_service_level:.2%}")
print(f"Average occupancy: {merged['occupancy_rate'].mean():.2%}")
print(f"Average adherence: {adherence:.2%}")
print(f"Absence rate: {absence_rate:.2%}")

merged["month"] = merged["interval_date"].dt.to_period("M").astype(str)
monthly = merged.groupby("month", as_index=False).agg(
    actual_contacts=("actual_contacts", "sum"),
    forecast_contacts=("forecast_contacts", "sum"),
    weighted_service_level=("service_level_pct", "mean"),
    avg_occupancy=("occupancy_rate", "mean"),
    understaffed_intervals=("staffing_gap", lambda values: (values < 0).sum()),
)
monthly.to_csv(
    DATA / "python_monthly_workforce_summary.csv",
    index=False,
)

database = sqlite3.connect(DATA / "workforce_planning.db")
query = """
SELECT
    channel,
    ROUND(
        100.0 * SUM(ABS(actual_contacts - forecast_contacts))
        / NULLIF(SUM(actual_contacts), 0),
        2
    ) AS wape_pct,
    ROUND(
        100.0 * SUM(service_level_pct * actual_contacts)
        / NULLIF(SUM(actual_contacts), 0),
        2
    ) AS weighted_service_level_pct
FROM interval_demand
GROUP BY channel
ORDER BY wape_pct DESC;
"""
channel_summary = pd.read_sql_query(query, database)
database.close()

print("\nChannel summary:")
print(channel_summary.to_string(index=False))
