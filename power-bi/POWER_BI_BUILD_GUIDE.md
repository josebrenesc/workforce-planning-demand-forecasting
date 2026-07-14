# Power BI Build Guide

## Import cleaned CSV files

- channels_clean.csv
- agents_clean.csv
- interval_demand_clean.csv
- staffing_requirements_clean.csv
- forecast_versions_clean.csv
- schedules_clean.csv
- attendance_clean.csv
- scenario_planning_clean.csv

Rename the tables to:

- Channels
- Agents
- Interval_Demand
- Staffing_Requirements
- Forecast_Versions
- Schedules
- Attendance
- Scenario_Planning

## Relationships

Use one-to-many, single-direction relationships where possible:

- Agents[agent_id] → Schedules[agent_id]
- Agents[agent_id] → Attendance[agent_id]
- Schedules[schedule_id] → Attendance[schedule_id]
- Interval_Demand[interval_id] → Staffing_Requirements[interval_id]

Create a Date table and relate it to interval, forecast target, schedule, and
attendance dates. Create a Time table for interval-level analysis.

## Recommended pages

### 1. Executive Workforce Overview
KPI cards:
- Actual Contacts
- WAPE
- Weighted Service Level
- Average Occupancy
- Average Shrinkage
- Average Schedule Adherence
- Absence Rate
- Understaffing Cost

Visuals:
- Monthly actual versus forecast
- Monthly service level and WAPE
- Staffing status distribution
- Channel performance

### 2. Demand Forecasting
- Actual versus forecast by month
- WAPE and bias by channel
- Initial versus revised forecast accuracy
- Daily forecast variance
- Forecast error by weekday and interval

### 3. Staffing & Capacity
- Required, scheduled, and actual staff
- Staffing gap by interval
- Understaffed intervals
- Occupancy and shrinkage
- Cost of staffing imbalance

### 4. Intraday Performance
- Contacts by half-hour interval
- Required versus actual staff
- Service level by interval
- Abandonment and email backlog
- Peak demand periods

### 5. Attendance & Adherence
- Schedule adherence by team, site, and channel
- Absence rate
- Late minutes
- Overtime
- Agent-level detail table

### 6. Scenario Planning
- Demand-growth scenarios
- Shrinkage-improvement scenarios
- AHT-improvement scenarios
- Required scheduled hours
- Projected service level
- Projected operational cost

Use the measures in `measures.dax`.
