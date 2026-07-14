# Project Walkthrough

## 1. Define the planning problem

The project connects forecast demand to staffing requirements, service outcomes,
attendance, and operational cost.

## 2. Inspect the raw data

The raw files intentionally include:

- Duplicate interval, staffing, forecast, schedule, and attendance records
- Inconsistent channel and site formatting
- Missing experience and absence categories

## 3. Clean and validate

The cleaning workflow:

- Removes duplicate primary keys
- Standardizes channel and site categories
- Validates contact, staffing, adherence, occupancy, and service-level ranges
- Confirms one-to-one interval relationships
- Checks schedule and attendance consistency

## 4. Analyze forecast performance

WAPE measures total absolute error relative to total actual volume. MAPE is used
at daily forecast-version level. Bias indicates systematic over- or underforecasting.

## 5. Calculate staffing requirements

The educational model converts forecast workload into net productive staff using:

- Forecast contacts
- Average handle time
- Interval length
- Target occupancy
- Channel concurrency
- Capacity buffer

Gross scheduled staff is then adjusted for shrinkage.

## 6. Evaluate operational outcomes

The project measures:

- Forecast WAPE and bias
- Required, scheduled, and actual staff
- Staffing gap
- Service level
- Occupancy
- Shrinkage
- Abandonment and backlog
- Schedule adherence
- Absence and overtime
- Under- and overstaffing cost

## 7. Simulate scenarios

Scenarios test demand growth, shrinkage reduction, and AHT improvement. Results
compare required hours, projected service level, abandonments, and operating cost.

## 8. Interpret carefully

Forecast accuracy, staffing, occupancy, service level, and cost must be evaluated
together. A single KPI should not be optimized in isolation.
