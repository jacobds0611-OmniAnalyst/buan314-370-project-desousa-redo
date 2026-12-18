# Proposal — preliminary, pending student wording and source verification

## Decision-maker
Air quality management official in Fresno County (student selected).

## Working drafts
- Descriptive: An air quality management official needs to understand how daily AQI (AQI points) in Fresno County, 2020–2024, varied by season, weather and dominant pollutant to identify when poor conditions were most common.
- Predictive: At the beginning of each target day, estimate Fresno County daily AQI (points) and whether it exceeds 100 using previous-day AQI/weather and known calendar data, to anticipate days that may warrant public advisories. Confirm reporting availability; historic data may be revised or delayed.
- Prescriptive: Decide which days to issue advisories to minimize AQI > 100 days without an advisory subject to limited staffing and communication resources. The numerical resource constraint would require additional data; no optimization will be performed.

These are assistant-assisted drafts, not represented as the student's own final wording.

## Preliminary viability scorecard

| Criterion | Status | Evidence or remaining check |
|---|---|---|
| Access | Concern | EPA and NOAA public download portals located; raw file download and student confirmation pending. |
| License | Pass (preliminary) | EPA permits noncommercial scientific/educational use; NOAA government works generally public domain, with third-party exceptions. Confirm exact dataset terms. |
| Relevance | Pass | AQI and binary AQI >100, weather, calendar, pollutant. |
| Granularity | Pass | One row per calendar day in Fresno County. |
| Size | Pass | 1,827 observations, 18 variables, 2020-01-01 through 2024-12-31. |
| Variable mix | Pass | Multiple numeric variables, season and defining pollutant; binary target. |
| Correlation | Pass (preliminary) | Previous-day AQI correlates 0.785 with AQI and 0.621 with binary target (1,826 paired rows). Previous-day high temperature 0.367 and 0.333. R verification pending. |
| Documentation | Concern | Publisher documentation identified; exact station and variable/units checks pending. |
| Provenance | Concern | Exact station and raw-file identity and merge must be verified. |
| Privacy and ethics | Pass | No individual identifiers in supplied dataset. |
| Room to grow | Concern | Advisory decision possible; staffing, communications budget, past advisory and impact data not included. |

Sources: https://aqs.epa.gov/aqsweb/airdata/download_files.html ; https://www.ncei.noaa.gov/pub/data/ghcn/daily/readme.txt
