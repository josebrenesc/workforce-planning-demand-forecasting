-- Core workforce planning KPIs

SELECT
    SUM(d.actual_contacts) AS actual_contacts,
    SUM(d.forecast_contacts) AS forecast_contacts,
    ROUND(
        100.0 * SUM(ABS(d.actual_contacts - d.forecast_contacts))
        / NULLIF(SUM(d.actual_contacts), 0),
        2
    ) AS wape_pct,
    ROUND(
        100.0 * SUM(d.service_level_pct * d.actual_contacts)
        / NULLIF(SUM(d.actual_contacts), 0),
        2
    ) AS weighted_service_level_pct,
    ROUND(100.0 * AVG(s.occupancy_rate), 2) AS avg_occupancy_pct,
    ROUND(100.0 * AVG(s.shrinkage_rate), 2) AS avg_shrinkage_pct,
    SUM(CASE WHEN s.staffing_gap < 0 THEN 1 ELSE 0 END) AS understaffed_intervals,
    SUM(CASE WHEN s.staffing_gap > 0 THEN 1 ELSE 0 END) AS overstaffed_intervals,
    SUM(d.abandoned_contacts) AS abandoned_contacts,
    SUM(d.backlog_added) AS backlog_added,
    ROUND(SUM(s.estimated_understaffing_cost_usd), 2) AS understaffing_cost_usd,
    ROUND(SUM(s.estimated_overstaffing_cost_usd), 2) AS overstaffing_cost_usd
FROM interval_demand d
JOIN staffing_requirements s ON d.interval_id = s.interval_id;

SELECT
    ROUND(100.0 * AVG(schedule_adherence_pct), 2) AS avg_schedule_adherence_pct,
    ROUND(
        100.0 * SUM(absent_minutes) / NULLIF(SUM(scheduled_minutes), 0),
        2
    ) AS absence_rate_pct,
    ROUND(SUM(overtime_minutes) / 60.0, 2) AS overtime_hours,
    ROUND(SUM(scheduled_minutes) / 60.0, 2) AS scheduled_hours,
    ROUND(SUM(actual_logged_minutes) / 60.0, 2) AS logged_hours
FROM attendance;
