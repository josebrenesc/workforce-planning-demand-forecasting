"""
Forecast accuracy analysis using WAPE, MAPE, and bias.

Run from the project root:
    python python/forecast_accuracy_analysis.py
"""

from pathlib import Path
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data" / "processed"

intervals = pd.read_csv(
    DATA / "interval_demand_clean.csv",
    parse_dates=["interval_date"],
)
versions = pd.read_csv(
    DATA / "forecast_versions_clean.csv",
    parse_dates=["forecast_date", "target_date"],
)

def wape(actual: pd.Series, forecast: pd.Series) -> float:
    denominator = actual.sum()
    if denominator == 0:
        return 0.0
    return (actual - forecast).abs().sum() / denominator

overall_wape = wape(
    intervals["actual_contacts"],
    intervals["forecast_contacts"],
)
overall_bias = (
    intervals["forecast_contacts"] - intervals["actual_contacts"]
).mean()

print(f"Overall WAPE: {overall_wape:.2%}")
print(f"Average interval bias: {overall_bias:.2f} contacts")

channel_rows = []
for channel, frame in intervals.groupby("channel"):
    channel_rows.append({
        "channel": channel,
        "actual_contacts": frame["actual_contacts"].sum(),
        "forecast_contacts": frame["forecast_contacts"].sum(),
        "wape": wape(
            frame["actual_contacts"],
            frame["forecast_contacts"],
        ),
        "avg_bias": (
            frame["forecast_contacts"] - frame["actual_contacts"]
        ).mean(),
    })
channel_accuracy = pd.DataFrame(channel_rows)

version_rows = []
for (version, channel), frame in versions.groupby(
    ["forecast_version", "channel"]
):
    version_rows.append({
        "forecast_version": version,
        "channel": channel,
        "forecast_days": len(frame),
        "avg_mape": frame["absolute_percentage_error"].mean(),
        "wape": (
            frame["absolute_error"].sum()
            / frame["actual_contacts"].sum()
        ),
        "avg_bias_contacts": (
            frame["forecast_contacts"] - frame["actual_contacts"]
        ).mean(),
    })
version_accuracy = pd.DataFrame(version_rows)

channel_accuracy.to_csv(
    DATA / "python_channel_forecast_accuracy.csv",
    index=False,
)
version_accuracy.to_csv(
    DATA / "python_forecast_version_accuracy.csv",
    index=False,
)

print("\nChannel accuracy:")
print(channel_accuracy.to_string(index=False))

print("\nForecast-version accuracy:")
print(version_accuracy.to_string(index=False))
