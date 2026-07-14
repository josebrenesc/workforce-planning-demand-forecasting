-- Team and site attendance performance

SELECT
    team_name,
    site,
    channel,
    COUNT(*) AS scheduled_shifts,
    ROUND(SUM(scheduled_minutes) / 60.0, 2) AS scheduled_hours,
    ROUND(SUM(actual_logged_minutes) / 60.0, 2) AS logged_hours,
    ROUND(
        100.0 * SUM(absent_minutes) / NULLIF(SUM(scheduled_minutes), 0),
        2
    ) AS absence_rate_pct,
    ROUND(100.0 * AVG(schedule_adherence_pct), 2) AS avg_adherence_pct,
    ROUND(AVG(late_minutes), 2) AS avg_late_minutes,
    ROUND(SUM(overtime_minutes) / 60.0, 2) AS overtime_hours
FROM attendance
GROUP BY team_name, site, channel
ORDER BY avg_adherence_pct DESC;

-- Agent attendance table with a minimum shift threshold

SELECT
    a.agent_id,
    a.team_name,
    a.site,
    a.primary_channel,
    a.experience_level,
    COUNT(att.attendance_id) AS scheduled_shifts,
    ROUND(
        100.0 * SUM(att.absent_minutes) / NULLIF(SUM(att.scheduled_minutes), 0),
        2
    ) AS absence_rate_pct,
    ROUND(100.0 * AVG(att.schedule_adherence_pct), 2) AS avg_adherence_pct,
    ROUND(SUM(att.overtime_minutes) / 60.0, 2) AS overtime_hours
FROM agents a
JOIN attendance att ON a.agent_id = att.agent_id
GROUP BY
    a.agent_id,
    a.team_name,
    a.site,
    a.primary_channel,
    a.experience_level
HAVING COUNT(att.attendance_id) >= 100
ORDER BY avg_adherence_pct DESC;
