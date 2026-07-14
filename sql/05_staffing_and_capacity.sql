-- Staffing gap and capacity by channel

SELECT
    channel,
    COUNT(*) AS intervals,
    SUM(required_staff) AS required_staff_units,
    SUM(scheduled_staff) AS scheduled_staff_units,
    SUM(actual_staff) AS actual_staff_units,
    ROUND(AVG(staffing_gap), 2) AS avg_staffing_gap,
    SUM(CASE WHEN staffing_gap < 0 THEN 1 ELSE 0 END) AS understaffed_intervals,
    SUM(CASE WHEN staffing_gap = 0 THEN 1 ELSE 0 END) AS on_target_intervals,
    SUM(CASE WHEN staffing_gap > 0 THEN 1 ELSE 0 END) AS overstaffed_intervals,
    ROUND(100.0 * AVG(shrinkage_rate), 2) AS avg_shrinkage_pct,
    ROUND(100.0 * AVG(occupancy_rate), 2) AS avg_occupancy_pct,
    ROUND(SUM(estimated_understaffing_cost_usd), 2) AS understaffing_cost_usd,
    ROUND(SUM(estimated_overstaffing_cost_usd), 2) AS overstaffing_cost_usd
FROM staffing_requirements
GROUP BY channel
ORDER BY understaffing_cost_usd DESC;

-- Intervals with the largest negative staffing gaps

SELECT
    interval_date,
    interval_start,
    channel,
    required_staff,
    scheduled_staff,
    actual_staff,
    staffing_gap,
    ROUND(100.0 * shrinkage_rate, 2) AS shrinkage_pct,
    ROUND(100.0 * occupancy_rate, 2) AS occupancy_pct,
    estimated_understaffing_cost_usd
FROM staffing_requirements
WHERE staffing_gap < 0
ORDER BY staffing_gap ASC, estimated_understaffing_cost_usd DESC
LIMIT 50;
