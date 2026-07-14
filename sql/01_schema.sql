-- Workforce Planning & Demand Forecasting Analytics
-- SQLite schema for the cleaned synthetic dataset.

PRAGMA foreign_keys = ON;

CREATE TABLE channels (
    channel_id TEXT PRIMARY KEY,
    channel_name TEXT NOT NULL,
    interval_minutes INTEGER,
    sla_target_seconds INTEGER,
    sla_target_pct REAL,
    target_occupancy REAL,
    concurrency_factor REAL,
    base_aht_seconds INTEGER,
    cost_per_abandonment_usd REAL
);

CREATE TABLE agents (
    agent_id TEXT PRIMARY KEY,
    team_name TEXT,
    site TEXT,
    primary_channel TEXT,
    experience_level TEXT,
    employment_type TEXT,
    hire_date TEXT,
    hourly_cost_usd REAL,
    active_flag INTEGER
);

CREATE TABLE interval_demand (
    interval_id TEXT PRIMARY KEY,
    interval_date TEXT NOT NULL,
    interval_start TEXT NOT NULL,
    channel TEXT NOT NULL,
    forecast_contacts INTEGER,
    actual_contacts INTEGER,
    offered_contacts INTEGER,
    answered_contacts INTEGER,
    abandoned_contacts INTEGER,
    backlog_added INTEGER,
    forecast_absolute_error INTEGER,
    forecast_ape REAL,
    actual_aht_seconds INTEGER,
    average_speed_answer_seconds INTEGER,
    service_level_pct REAL
);

CREATE TABLE staffing_requirements (
    interval_id TEXT PRIMARY KEY,
    interval_date TEXT NOT NULL,
    interval_start TEXT NOT NULL,
    channel TEXT NOT NULL,
    required_staff INTEGER,
    scheduled_staff INTEGER,
    actual_staff INTEGER,
    staffing_gap INTEGER,
    shrinkage_rate REAL,
    occupancy_rate REAL,
    understaffed_minutes INTEGER,
    overstaffed_minutes INTEGER,
    estimated_understaffing_cost_usd REAL,
    estimated_overstaffing_cost_usd REAL,
    FOREIGN KEY (interval_id) REFERENCES interval_demand(interval_id)
);

CREATE TABLE forecast_versions (
    forecast_version_id TEXT PRIMARY KEY,
    forecast_date TEXT,
    target_date TEXT,
    channel TEXT,
    forecast_version TEXT,
    lead_time_days INTEGER,
    forecast_contacts INTEGER,
    actual_contacts INTEGER,
    absolute_error INTEGER,
    absolute_percentage_error REAL
);

CREATE TABLE schedules (
    schedule_id TEXT PRIMARY KEY,
    agent_id TEXT NOT NULL,
    schedule_date TEXT,
    channel TEXT,
    shift_start TEXT,
    shift_end TEXT,
    scheduled_minutes INTEGER,
    planned_break_minutes INTEGER,
    team_name TEXT,
    site TEXT,
    FOREIGN KEY (agent_id) REFERENCES agents(agent_id)
);

CREATE TABLE attendance (
    attendance_id TEXT PRIMARY KEY,
    schedule_id TEXT NOT NULL,
    agent_id TEXT NOT NULL,
    attendance_date TEXT,
    channel TEXT,
    scheduled_minutes INTEGER,
    actual_logged_minutes INTEGER,
    absent_minutes INTEGER,
    late_minutes INTEGER,
    early_leave_minutes INTEGER,
    overtime_minutes INTEGER,
    schedule_adherence_pct REAL,
    absence_reason TEXT,
    team_name TEXT,
    site TEXT,
    FOREIGN KEY (schedule_id) REFERENCES schedules(schedule_id),
    FOREIGN KEY (agent_id) REFERENCES agents(agent_id)
);

CREATE TABLE scenario_planning (
    scenario_id TEXT PRIMARY KEY,
    scenario_name TEXT,
    demand_multiplier REAL,
    shrinkage_assumption REAL,
    aht_multiplier REAL,
    required_staff_hours REAL,
    scheduled_staff_hours_needed REAL,
    staffing_variance_hours REAL,
    projected_service_level_pct REAL,
    projected_abandonments INTEGER,
    projected_operational_cost_usd REAL
);
