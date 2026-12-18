# Proposed join — approved and executed

This is a read-only planning check. No joined or cleaned dataset was written during planning; the approved join was subsequently executed.

Proposed keys: EPA Date and NOAA DATE, restricted to Fresno County (state code 06 / county code 019) and Fresno Yosemite International station USW00093193 from 2020-01-01 through 2024-12-31.

| Table | Rows | Duplicate dates | Distinct dates | Missing calendar days | Start | End | Unmatched to other table |
|---|---:|---:|---:|---:|---|---|---:|
| EPA Fresno County | 1827 | 0 | 1827 | 0 | 2020-01-01 | 2024-12-31 | 0 |
| NOAA Fresno Airport | 1827 | 0 | 1827 | 0 | 2020-01-01 | 2024-12-31 | 0 |

Relationship: one-to-one. Proposed left join would preserve all 1827 Fresno AQI rows. Every calendar day with AQI is kept. Missing individual measurements are not missing date matches.

| Candidate weather variable | Missing observations |
|---|---:|
| TMAX | 0 |
| TMIN | 0 |
| PRCP | 0 |
| AWND | 7 |
| RHAV | 4 |

Decision approved 2026-12-17: join the two tables on Date/DATE, preserving every AQI calendar day; retain missing weather observations rather than impute or delete rows. Separate cleaning plan and approvals follow.

Student requested further analysis before approval. Read-only weather check: 11 distinct days missing either wind or humidity, zero missing both. Wind missing dates: 2023-01-14, 2023-01-15, 2023-01-18, 2023-03-17, 2023-05-03, 2023-05-12, 2023-05-13. Humidity missing dates: 2021-06-30, 2021-07-11, 2022-06-10, 2024-11-22. No join or cleaning performed.

Join executed by scripts/03_join.R; 1827 expected rows, 1827 actual rows, 121 columns. All 7 missing wind and 4 missing humidity values retained.

