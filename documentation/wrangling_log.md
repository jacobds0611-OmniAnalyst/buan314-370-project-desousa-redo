# Wrangling log

Only the scope and join below have been approved and executed. No rows with missing weather were removed; no values imputed. All source checksums were verified first.

| Step | Approved change | Reason | Rows before | Rows after | Script |
|---|---|---|---:|---:|---|
| 1 | Select Fresno County from five annual nationwide EPA files | Project geography and years | 1631727 | 1827 | scripts/03_join.R |
| 2 | Select station USW00093193 and 2020-2024 weather | Match AQI scope | 30291 | 1827 | scripts/03_join.R |
| 3 | One-to-one left join on calendar date; retain all AQI dates and missing weather | Analyst approved preservation | 1827 | 1827 | scripts/03_join.R |

Expected and actual joined row count: 1827. No dates dropped at join. Intermediate file preserves all source columns except the duplicate weather date key; the final analytical column selection and unit conversions await approval.
