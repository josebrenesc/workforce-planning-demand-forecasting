-- Forecast accuracy by month and channel

SELECT
    SUBSTR(interval_date, 1, 7) AS month,
    channel,
    SUM(actual_contacts) AS actual_contacts,
    SUM(forecast_contacts) AS forecast_contacts,
    ROUND(
        100.0 * SUM(ABS(actual_contacts - forecast_contacts))
        / NULLIF(SUM(actual_contacts), 0),
        2
    ) AS wape_pct,
    ROUND(AVG(forecast_contacts - actual_contacts), 2) AS avg_interval_bias
FROM interval_demand
GROUP BY SUBSTR(interval_date, 1, 7), channel
ORDER BY month, channel;

-- Compare initial and revised daily forecasts

SELECT
    forecast_version,
    channel,
    COUNT(*) AS forecast_days,
    ROUND(100.0 * AVG(absolute_percentage_error), 2) AS avg_mape_pct,
    ROUND(
        100.0 * SUM(absolute_error) / NULLIF(SUM(actual_contacts), 0),
        2
    ) AS wape_pct,
    ROUND(AVG(forecast_contacts - actual_contacts), 2) AS avg_bias_contacts
FROM forecast_versions
GROUP BY forecast_version, channel
ORDER BY forecast_version, channel;
