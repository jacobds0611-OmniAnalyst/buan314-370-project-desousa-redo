# Proposed cleaning plan — approved by analyst on 2026-12-18

The scope filters and one-to-one join are already approved and recorded in wrangling_log.md. Retention of all dates and missing values is also approved.

| Step | Problem or change | Alternatives | Recommended action and rationale | Impact | Analyst decision |
|---|---|---|---|---|---|
| 4 | Missing wind (7) and humidity (4) on 11 distinct days | Delete incomplete dates; impute; retain missing | Keep every row and leave missing values NA; no unsupported estimates. | 1827 rows, zero removed | Retain; approved 2026-12-17 |
| 5 | 121 intermediate columns, many metadata/unused weather fields | Keep all; select relevant fields | Select Date, AQI, Category, Defining Parameter, Number of Sites Reporting, TMAX, TMIN, PRCP, AWND, RHAV; preserve the full intermediate and raw files. | 121 to 10 base columns; zero rows removed | Approved 2026-12-18 |
| 6 | Raw units and labels difficult to read | Keep original units/name; convert to US customary units | Rename to clear snake_case; convert high/low from tenths Celsius to Fahrenheit; precipitation from tenths mm to inches; wind from tenths m/s to mph; humidity remains percent; keep full numeric precision, round only display. | Same 10 columns; zero rows removed; NAs unchanged | Approved 2026-12-18 |
| 7 | Calendar groups and binary target needed | Continuous date only; derive explicit calendar/group variables | Add year, month, season (winter DJF, spring MAM, summer JJA, fall SON), weekend (Sat/Sun=1), unhealthy (AQI >100=1), rain_day (precipitation >0=1), wind_band (<5 mph, 5 to <10 mph, >=10 mph). | Add 7 columns; zero rows removed | Approved 2026-12-18 |
| 8 | Predictive inputs must be available before target day | Same-day weather (leakage); previous-day values | Sort by date and add previous-day AQI, high/low temperature, precipitation, wind and humidity. First day has no prior day. Missing source weather remains missing in subsequent lag. Calendar variables known beforehand. | Add 6 columns; final 23 columns / 1827 rows; zero rows removed | Approved 2026-12-18 |

Forecast use assumes prior-day summaries were available in time; actual real-time availability and reporting delays are limitations. Descriptive associations are not causal. No source or intermediate files are altered.

