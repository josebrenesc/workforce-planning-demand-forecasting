-- Intraday demand, staffing, and service level

SELECT
    d.interval_start,
    d.channel,
    ROUND(AVG(d.actual_contacts), 2) AS avg_actual_contacts,
    ROUND(AVG(d.forecast_contacts), 2) AS avg_forecast_contacts,
    ROUND(AVG(s.required_staff), 2) AS avg_required_staff,
    ROUND(AVG(s.actual_staff), 2) AS avg_actual_staff,
    ROUND(AVG(s.staffing_gap), 2) AS avg_staffing_gap,
    ROUND(
        100.0 * SUM(d.service_level_pct * d.actual_contacts)
        / NULLIF(SUM(d.actual_contacts), 0),
        2
    ) AS weighted_service_level_pct,
    ROUND(100.0 * AVG(s.occupancy_rate), 2) AS avg_occupancy_pct,
    SUM(d.abandoned_contacts) AS abandoned_contacts,
    SUM(d.backlog_added) AS backlog_added
FROM interval_demand d
JOIN staffing_requirements s ON d.interval_id = s.interval_id
GROUP BY d.interval_start, d.channel
ORDER BY d.interval_start, d.channel;
