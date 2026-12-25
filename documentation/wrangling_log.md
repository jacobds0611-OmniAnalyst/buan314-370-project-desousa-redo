# Wrangling log

Only the scope and join below have been approved and executed. No rows with missing weather were removed; no values imputed. All source checksums were verified first.

| Step | Approved change | Reason | Rows before | Rows after | Script |
|---|---|---|---:|---:|---|
| 1 | Select Fresno County from five annual nationwide EPA files | Project geography and years | 1631727 | 1827 | scripts/03_join.R |
| 2 | Select station USW00093193 and 2020-2024 weather | Match AQI scope | 30291 | 1827 | scripts/03_join.R |
| 3 | One-to-one left join on calendar date; retain all AQI dates and missing weather | Analyst approved preservation | 1827 | 1827 | scripts/03_join.R |

Expected and actual joined row count: 1827. No dates dropped at join. Intermediate file preserves all source columns except the duplicate weather date key; the final analytical column selection and unit conversions await approval.

## Approved analytical preparation

| Step | Approved change | Reason | Rows before | Rows after | Script |
|---|---|---|---:|---:|---|
| 4 | Retain 11 distinct dates missing wind or humidity; no imputation | Keep valid AQI and available weather | 1827 | 1827 | scripts/05_clean.R |
| 5 | Select 10 base variables from 121-column intermediate | Retain analysis-relevant columns; full raw material stays intact | 1827 | 1827 | scripts/05_clean.R |
| 6 | Rename base variables and convert units (tenths C to F, tenths mm to inches, tenths m/s to mph); retain numeric precision | Interpretable units | 1827 | 1827 | scripts/05_clean.R |
| 7 | Derive year, month, season, weekend, unhealthy AQI >100, rain_day and wind_band | Calendar groups, weather comparisons and binary outcome | 1827 | 1827 | scripts/05_clean.R |
| 8 | Sort by date; create six previous-day variables | Prediction uses only earlier observations; first date remains NA | 1827 | 1827 | scripts/05_clean.R |

Final analytical data: 1827 rows x 23 columns. No rows removed after joining; no imputation. There are 1815 complete rows with all six prior-day predictors, or 1819 with only prior-day AQI, high temperature and wind.


## Interactive presentation export — Prompt 11.1 (2026-12-24)

| Step | Presentation-only representation | Rows before | Rows after | Script |
|---|---|---:|---:|---|
| 9 | Shared daily records include only needed fields and a missing-weather display flag; all dates retained, full numeric precision, no sampling or imputation. Original processed CSV unchanged. | 1827 | 1827 | scripts/18_interactive_export.R |

For the HTML views only: AQI histogram uses the original R 10-point right-inclusive bins (36 bins); seasonal weather boxplots use original R boxplot.stats (20 groups, 293 outliers, including duplicate marks). Missing measurements are excluded only from their corresponding plot pairs. Existing summary tables, correlation values/counts and model prediction/bin outputs are reused, not refitted or rounded at export. These representations do not change the analytical dataset or its row/column count.
