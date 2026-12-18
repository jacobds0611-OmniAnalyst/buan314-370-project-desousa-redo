# Raw data audit — Part 5.1

Run scripts/04_audit.R after scripts/01_download.R, scripts/02_plan_join.R and scripts/03_join.R. It profiles every raw and scoped joined column (283 source-column combinations) without changing data. Full profiles: ../output/tables/raw_column_audit.csv. Explicit validation results: ../output/tables/audit_checks.csv. All 11 missing-weather examples: ../output/tables/audit_missing_examples.csv.

| Check | Result |
|---|---:|
| EPA nationwide source rows | 1,631,727 |
| EPA Fresno County dates | 1,827 |
| NOAA source rows | 30,291 |
| NOAA scoped weather dates | 1,827 |
| Joined dates | 1,827 |
| Joined columns | 121 |
| Duplicate dates | 0 |
| Outside scope dates | 0 |
| Missing AQI | 0 |
| AQI below zero | 0 |
| AQI category inconsistent with threshold | 0 |
| High temperature below low temperature | 0 |
| Negative precipitation or wind | 0 |
| Relative humidity outside 0–100% | 0 |
| Nonempty NOAA quality flags for TMAX/TMIN/PRCP/AWND/RHAV | 0 |
| Days missing wind | 7 |
| Days missing humidity | 4 |

The source measurements use tenths of degrees Celsius (TMAX/TMIN), tenths of mm (PRCP), tenths m/s (AWND) and percent (RHAV), per data/raw/readme.txt. Raw numerical ranges are preserved in the intermediate table. No unexplained spelling differences in the six AQI categories or the three defining pollutant labels were observed.

Examples: 2023-01-14, 2023-01-15 and 2023-01-18 are missing wind; 2021-06-30, 2021-07-11 and 2022-06-10 are missing humidity. The full list is saved in the examples CSV.

The 121-column intermediate is not the final analytic table. Exclude unused metadata and meteorological elements only after approval; source and intermediate files preserve them. No cleaning, conversions, imputation or new derived variables have occurred yet.
