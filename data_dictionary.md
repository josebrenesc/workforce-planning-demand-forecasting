# Data Dictionary

All companies, agents, schedules, demand, and operational results are synthetic.

## `channels`

| Column | Description |
|---|---|
| `channel_id` | Unique channel identifier |
| `channel_name` | Voice, Chat, or Email |
| `interval_minutes` | Length of each planning interval |
| `sla_target_seconds` | Synthetic channel service target |
| `sla_target_pct` | Target share of contacts meeting SLA |
| `target_occupancy` | Target productive occupancy |
| `concurrency_factor` | Simultaneous-work assumption |
| `base_aht_seconds` | Baseline average handle time |
| `cost_per_abandonment_usd` | Synthetic cost assumption |

## `agents`

| Column | Description |
|---|---|
| `agent_id` | Unique synthetic agent identifier |
| `team_name` | Assigned workforce team |
| `site` | Costa Rica, Mexico, or Remote US |
| `primary_channel` | Primary supported channel |
| `experience_level` | Junior, Intermediate, or Senior |
| `employment_type` | Full-Time or Part-Time |
| `hire_date` | Synthetic hire date |
| `hourly_cost_usd` | Synthetic hourly labor cost |
| `active_flag` | Current active-agent indicator |

## `interval_demand`

| Column | Description |
|---|---|
| `interval_id` | Unique half-hour interval and channel identifier |
| `interval_date` | Date represented by the interval |
| `interval_start` | Half-hour start time |
| `channel` | Voice, Chat, or Email |
| `forecast_contacts` | Forecast contact volume |
| `actual_contacts` | Observed synthetic contact volume |
| `offered_contacts` | Contacts offered to the operation |
| `answered_contacts` | Contacts handled |
| `abandoned_contacts` | Contacts abandoned before handling |
| `backlog_added` | Unprocessed email contacts added to backlog |
| `forecast_absolute_error` | Absolute forecast error |
| `forecast_ape` | Absolute percentage error for the interval |
| `actual_aht_seconds` | Observed synthetic average handle time |
| `average_speed_answer_seconds` | Average wait before handling |
| `service_level_pct` | Share of contacts meeting the synthetic SLA |

## `staffing_requirements`

| Column | Description |
|---|---|
| `interval_id` | Interval foreign key |
| `interval_date` | Date represented by the interval |
| `interval_start` | Half-hour start time |
| `channel` | Voice, Chat, or Email |
| `required_staff` | Net productive staff requirement |
| `scheduled_staff` | Gross staff scheduled before shrinkage |
| `actual_staff` | Staff available after shrinkage |
| `staffing_gap` | Actual staff minus required staff |
| `shrinkage_rate` | Unavailable scheduled-time share |
| `occupancy_rate` | Workload divided by available productive capacity |
| `understaffed_minutes` | Staff-minutes below requirement |
| `overstaffed_minutes` | Staff-minutes above requirement |
| `estimated_understaffing_cost_usd` | Synthetic cost of insufficient capacity |
| `estimated_overstaffing_cost_usd` | Synthetic excess labor cost |

## `forecast_versions`

| Column | Description |
|---|---|
| `forecast_version_id` | Unique forecast version identifier |
| `forecast_date` | Date the forecast was produced |
| `target_date` | Date being forecast |
| `channel` | Forecasted channel |
| `forecast_version` | Initial or Revised |
| `lead_time_days` | Days between forecast and target |
| `forecast_contacts` | Forecast daily contacts |
| `actual_contacts` | Observed daily contacts |
| `absolute_error` | Absolute forecast error |
| `absolute_percentage_error` | Daily absolute percentage error |

## `schedules`

| Column | Description |
|---|---|
| `schedule_id` | Unique scheduled shift |
| `agent_id` | Agent foreign key |
| `schedule_date` | Scheduled work date |
| `channel` | Scheduled channel |
| `shift_start` | Shift start timestamp |
| `shift_end` | Shift end timestamp |
| `scheduled_minutes` | Scheduled shift duration |
| `planned_break_minutes` | Planned break time |
| `team_name` | Assigned team |
| `site` | Assigned site |

## `attendance`

| Column | Description |
|---|---|
| `attendance_id` | Unique attendance record |
| `schedule_id` | Schedule foreign key |
| `agent_id` | Agent foreign key |
| `attendance_date` | Attendance date |
| `channel` | Supported channel |
| `scheduled_minutes` | Scheduled work minutes |
| `actual_logged_minutes` | Observed synthetic logged minutes |
| `absent_minutes` | Scheduled minutes not worked |
| `late_minutes` | Late-arrival minutes |
| `early_leave_minutes` | Early-departure minutes |
| `overtime_minutes` | Minutes worked beyond schedule |
| `schedule_adherence_pct` | Share of scheduled activity followed |
| `absence_reason` | Synthetic unplanned absence category |
| `team_name` | Assigned team |
| `site` | Assigned site |

## `scenario_planning`

| Column | Description |
|---|---|
| `scenario_id` | Unique scenario identifier |
| `scenario_name` | Scenario description |
| `demand_multiplier` | Demand assumption relative to baseline |
| `shrinkage_assumption` | Scenario shrinkage rate |
| `aht_multiplier` | AHT assumption relative to baseline |
| `required_staff_hours` | Projected productive staff hours |
| `scheduled_staff_hours_needed` | Gross hours required after shrinkage |
| `staffing_variance_hours` | Difference from baseline scheduled hours |
| `projected_service_level_pct` | Projected synthetic service level |
| `projected_abandonments` | Projected abandonments |
| `projected_operational_cost_usd` | Projected synthetic operating cost |
