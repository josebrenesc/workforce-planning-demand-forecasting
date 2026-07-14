# Executive Summary

## Portfolio results

- **1,376,672** contacts were analyzed across
  **39,312 half-hour channel intervals**.
- Overall forecast WAPE was **13.9%**.
- Weighted service level was **87.4%**.
- Average occupancy was **69.2%**.
- Average shrinkage was **22.7%**.
- **5,473** intervals were understaffed and
  **12,929** were overstaffed.
- Estimated understaffing cost was
  **$102,215.21**.
- Estimated overstaffing cost was
  **$98,048.85**.
- Average schedule adherence was
  **92.5%**.
- Absence rate was **7.3%**.
- The dataset includes **240 synthetic agents**.

## Key findings

1. **Email** had the weakest forecast
   accuracy with **15.3% WAPE**.
2. **Voice** had the lowest weighted
   service level at **85.9%**.
3. **Voice** generated the most
   understaffed intervals with
   **2,589 intervals**.
4. Peak average demand occurred at
   **11:30 in
   Voice**, averaging
   **90.3 contacts**.
5. The **Revised**
   Voice forecast had the strongest
   forecast-version WAPE at
   **4.3%**.
6. The lowest adherence segment was
   **Team Nova at
   Remote US**, with
   **90.1% adherence**.

## Recommendations

- Use revised forecasts closer to the target date while preserving initial
  forecasts for capacity and hiring decisions.
- Prioritize Voice peak intervals for schedule alignment and intraday management.
- Reduce staffing imbalance by moving flexible capacity between overstaffed and
  understaffed periods where channel skills allow.
- Track WAPE and bias together; an unbiased forecast can still have large errors.
- Review shrinkage assumptions separately from schedule adherence.
- Analyze absence and adherence by team, site, shift, and channel before taking action.
- Compare under- and overstaffing cost when selecting capacity scenarios.
- Validate capacity formulas with production routing, concurrency, and Erlang
  assumptions before operational use.

## Limitation

All results are synthetic. The staffing model is educational and does not replace
a production-grade forecasting, scheduling, or Erlang implementation.
