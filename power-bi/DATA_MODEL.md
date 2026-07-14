# Data model

```mermaid
erDiagram
    AGENTS ||--o{ SCHEDULES : receives
    AGENTS ||--o{ ATTENDANCE : records
    SCHEDULES ||--o| ATTENDANCE : produces
    INTERVAL_DEMAND ||--|| STAFFING_REQUIREMENTS : requires
```

Interval demand is the central operational fact table for forecasting and
service-level analysis. Staffing requirements contain interval-level capacity,
shrinkage, occupancy, gap, and cost measures. Agent schedules and attendance
support adherence and absence analysis.

The scenario table is disconnected and intended for comparison visuals.
