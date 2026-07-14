# Synthetic Data Generation Notes

The dataset was created for portfolio use with a fixed random seed.

## Scenario assumptions

- Activity covers October 2025 through June 2026.
- Demand is recorded in 30-minute intervals for Voice, Chat, and Email.
- Synthetic demand includes weekday, intraday, seasonal, growth, and event effects.
- Initial and revised forecast versions use different error distributions.
- Required staff is based on workload, target occupancy, concurrency, and buffer.
- Scheduled staff includes shrinkage assumptions.
- Service level and abandonment respond to synthetic capacity pressure.
- Agent schedules, attendance, adherence, absence, and overtime are generated separately.
- Raw files intentionally include realistic data-quality issues.

## Interpretation rule

These assumptions create patterns for learning and portfolio demonstration. They
are not estimates of real demand, productivity, labor cost, or service performance.
