"""
Simplified workforce-capacity and scenario model.

This is an educational capacity model, not a production Erlang implementation.

Run from the project root:
    python python/capacity_scenario_model.py
"""

from pathlib import Path
import math
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data" / "processed"

intervals = pd.read_csv(DATA / "interval_demand_clean.csv")
channels = pd.read_csv(DATA / "channels_clean.csv")

configuration = channels.set_index("channel_name").to_dict("index")

def required_staff(
    forecast_contacts: float,
    aht_seconds: float,
    interval_minutes: int,
    target_occupancy: float,
    concurrency_factor: float,
    buffer: float = 1.05,
) -> int:
    workload_minutes = forecast_contacts * aht_seconds / 60
    productive_minutes = (
        interval_minutes
        * target_occupancy
        * concurrency_factor
    )
    return max(
        1,
        math.ceil(workload_minutes / productive_minutes * buffer),
    )

sample = intervals.head(1000).copy()
sample["recalculated_required_staff"] = sample.apply(
    lambda row: required_staff(
        forecast_contacts=row["forecast_contacts"],
        aht_seconds=configuration[row["channel"]]["base_aht_seconds"],
        interval_minutes=int(configuration[row["channel"]]["interval_minutes"]),
        target_occupancy=configuration[row["channel"]]["target_occupancy"],
        concurrency_factor=configuration[row["channel"]]["concurrency_factor"],
    ),
    axis=1,
)

scenarios = []
for demand_multiplier, shrinkage, aht_multiplier in [
    (1.00, 0.24, 1.00),
    (1.10, 0.24, 1.00),
    (1.20, 0.24, 1.00),
    (1.00, 0.18, 1.00),
    (1.00, 0.24, 0.92),
    (1.10, 0.18, 0.92),
]:
    productive_factor = 1 - shrinkage
    required_hours_index = demand_multiplier * aht_multiplier
    scheduled_hours_index = required_hours_index / productive_factor
    scenarios.append({
        "demand_multiplier": demand_multiplier,
        "shrinkage": shrinkage,
        "aht_multiplier": aht_multiplier,
        "required_hours_index": required_hours_index,
        "scheduled_hours_index": scheduled_hours_index,
    })

pd.DataFrame(scenarios).to_csv(
    DATA / "python_capacity_scenarios.csv",
    index=False,
)

print(sample[
    [
        "interval_date",
        "interval_start",
        "channel",
        "forecast_contacts",
        "recalculated_required_staff",
    ]
].head(20).to_string(index=False))
