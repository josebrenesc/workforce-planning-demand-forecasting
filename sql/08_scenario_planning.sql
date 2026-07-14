-- Scenario planning comparison

SELECT
    scenario_name,
    ROUND(100.0 * demand_multiplier, 1) AS demand_index_pct,
    ROUND(100.0 * shrinkage_assumption, 1) AS shrinkage_pct,
    ROUND(100.0 * aht_multiplier, 1) AS aht_index_pct,
    required_staff_hours,
    scheduled_staff_hours_needed,
    staffing_variance_hours,
    ROUND(100.0 * projected_service_level_pct, 2) AS projected_service_level_pct,
    projected_abandonments,
    projected_operational_cost_usd
FROM scenario_planning
ORDER BY scenario_id;
