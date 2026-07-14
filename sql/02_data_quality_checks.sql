-- Data quality checks

-- Duplicate interval IDs
SELECT interval_id, COUNT(*) AS duplicate_count
FROM interval_demand
GROUP BY interval_id
HAVING COUNT(*) > 1;

-- Invalid demand or performance values
SELECT COUNT(*) AS invalid_interval_rows
FROM interval_demand
WHERE forecast_contacts < 0
   OR actual_contacts < 0
   OR answered_contacts < 0
   OR abandoned_contacts < 0
   OR service_level_pct NOT BETWEEN 0 AND 1;

-- Invalid staffing values
SELECT COUNT(*) AS invalid_staffing_rows
FROM staffing_requirements
WHERE required_staff < 0
   OR scheduled_staff < 0
   OR actual_staff < 0
   OR shrinkage_rate NOT BETWEEN 0 AND 1
   OR occupancy_rate NOT BETWEEN 0 AND 1;

-- Orphan staffing intervals
SELECT COUNT(*) AS orphan_staffing_rows
FROM staffing_requirements s
LEFT JOIN interval_demand d ON s.interval_id = d.interval_id
WHERE d.interval_id IS NULL;

-- Attendance consistency
SELECT COUNT(*) AS inconsistent_attendance_rows
FROM attendance
WHERE scheduled_minutes < 0
   OR actual_logged_minutes < 0
   OR absent_minutes < 0
   OR schedule_adherence_pct NOT BETWEEN 0 AND 1;

-- Standardized channels
SELECT channel, COUNT(*) AS row_count
FROM interval_demand
GROUP BY channel
ORDER BY row_count DESC;
