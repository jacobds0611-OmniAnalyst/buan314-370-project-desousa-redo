# Proposal - finalized problem statements and viability scorecard

## Decision-maker
Air quality management official in Fresno County (student selected).

## Final student-authored problem statements (Prompt 1.4)

The following are Jacob de Sousa's final redo-project statements, submitted and revised by him, reviewed under Prompt 1.4, and approved for verbatim saving. The wording review found zero remaining wording issues in each final statement. The descriptive statement's spoken 20-second check has not been independently verified.

- Descriptive: An air quality management official needs to understand how daily AQI (AQI points) and the percentage of days with AQI above 100 in Fresno County from 2020–2024 varied by season, weather, and defining pollutant to identify patterns in unhealthy air quality and help plan public advisories.
- Predictive: An air quality management official needs to estimate daily AQI (AQI points) and whether AQI will exceed 100 in Fresno County during 2020–2024, using yesterday's AQI, yesterday's high temperature, yesterday's wind speed, and today's known season at the beginning of each target day to help anticipate when public advisories may be needed. Predictions depend on previous-day measurements being available, which may be delayed or revised.
- Prescriptive: An air quality management official in Fresno County needs to use findings from the 2020–2024 historical analysis to decide which days to issue public air quality advisories to minimize the number of days with AQI above 100 that do not receive an advisory, while working within limited staffing and communication resources. Determining specific resource limits would require additional data, and no optimization will be performed in this project.

## Five-part verification table (Prompt 1.3)

Exact excerpts from the approved statements are shown below. The row unit for the historical analysis is one Fresno County calendar day; the prescriptive statement describes a future daily decision informed by that historical analysis, not retroactive advisories.

| Required part | Descriptive | Predictive | Prescriptive |
|---|---|---|---|
| Decision-maker | "An air quality management official" | "An air quality management official" | "An air quality management official in Fresno County" |
| Decision or need | "needs to understand how daily AQI (AQI points) and the percentage of days with AQI above 100 ... varied by season, weather, and defining pollutant" | "needs to estimate daily AQI (AQI points) and whether AQI will exceed 100" | "decide which days to issue public air quality advisories" |
| Outcome measure | "daily AQI (AQI points) and the percentage of days with AQI above 100" | "daily AQI (AQI points) and whether AQI will exceed 100" (yes/no) | "the number of days with AQI above 100 that do not receive an advisory" (count of days) |
| Scope | "daily AQI ... in Fresno County from 2020–2024" (one Fresno County calendar day) | "daily AQI ... in Fresno County during 2020–2024 ... at the beginning of each target day" (one target calendar day) | "in Fresno County ... findings from the 2020–2024 historical analysis ... which days to issue public air quality advisories" (daily prospective decision) |
| Value | "to identify patterns in unhealthy air quality and help plan public advisories" | "to help anticipate when public advisories may be needed" | "to minimize the number of days with AQI above 100 that do not receive an advisory, while working within limited staffing and communication resources" |

## Variables needed (Prompt 1.3)

### Descriptive

- Outcomes: `aqi` (AQI points), `unhealthy` (1 if AQI > 100, else 0); the percentage of unhealthy days is calculated as 100 times the number of unhealthy days divided by the number of valid AQI observations in each group, not a separate daily variable.
- Scope and comparison dimensions: `date`, `year`, `month`, `season`, `defining_pollutant`.
- Weather: `tmax_f`, `tmin_f`, `precip_in`, `wind_mph`, `humidity_pct`; existing derived grouping variables `rain_day` and `wind_band`. These are descriptive associations, not established causal drivers.

### Predictive

- Targets: `aqi` (AQI points) and `unhealthy` (yes/no encoded 1 if AQI > 100, otherwise 0).
- Exactly four approved predictors: `aqi_yesterday` (AQI points), `tmax_yesterday_f` (°F), `wind_yesterday_mph` (mph), `season` (the target day's known meteorological season).
- `date` identifies the target day. Both fitted models use the same 1,819 historical complete cases. Previous-day measurement availability is not verified for actual advisory decision times.

### Prescriptive (future work, not fitted)

- Decision variable: whether to issue a public advisory on each target day (yes/no); not recorded in the analytical dataset.
- Objective measure: count of days with observed AQI > 100 on which no advisory is issued. `date` and `unhealthy` are present; advisory decisions/history are not present, so the objective cannot be evaluated for actual past advisories with these data alone.
- Inputs: existing numeric AQI estimates and linear probability model estimates from the four approved predictors, subject to their documented limitations; actual advisory records, staffing capacity and communication resource limits would be needed for a future prescriptive analysis. No new variable or optimization is introduced here.

Prompt 1.4 wording review: complete and approved for documentation. Original working drafts and contemporaneous EDA/model traceability records remain part of the project's historical record; no analysis, data, figures or results were changed. The viability scorecard below was updated on December 24, 2026, using the completed validation and source records. The earlier preliminary version remains in Git history.

## Final viability review (December 24, 2026)

| Criterion | Status | Evidence or remaining check |
|---|---|---|
| Access | Pass | EPA and NOAA public portals and six archived source files supplied by the student; hashes and dimensions verified in R. Initial SSL download failure documented; source dictionaries manually obtained. See [provenance](data_provenance.md). |
| License | Pass (academic use and data redistribution evidence documented) | EPA AirData AQS dataset-specific public-domain guidance and NOAA GHCN-Daily US-station scope support academic replication with attribution. The exact USW00093193 CSV is from a US location; non-US restrictions are not applicable. See [source-specific terms and citations](data_provenance.md). Archived EPA FileFormats.html has third-party GPL notices; third-party component notices and GPL v2 text were added before publication. |
| Relevance | Pass | AQI and binary AQI >100, weather, calendar, pollutant. |
| Granularity | Pass | One row per calendar day in Fresno County. |
| Size | Pass | 1,827 observations, 23 variables, 2020-01-01 through 2024-12-31. |
| Variable mix | Pass | Multiple numeric variables, season and defining pollutant; binary target. |
| Correlation | Pass | Previous-day AQI correlates 0.785 with AQI and 0.621 with binary target (1,826 paired rows). Previous-day high temperature 0.367 and 0.333. Saved correlation matrix and pair counts verified; see [model plan](model_plan.md). |
| Documentation | Pass | Station USW00093193, publisher definitions, units, 23-variable codebook and wrangling log documented. |
| Provenance | Concern | Exact station, raw-file hashes, dimensions, join and validation confirmed. Original retrieval dates and exact NOAA daily build remain unverified; see [provenance](data_provenance.md). |
| Privacy and ethics | Pass | No individual identifiers in supplied dataset. |
| Room to grow | Pass | Descriptive and predictive analyses completed; future prescriptive work requires staffing, communications budget, past advisory and impact data. |

Sources: https://aqs.epa.gov/aqsweb/airdata/download_files.html ; https://www.ncei.noaa.gov/pub/data/ghcn/daily/readme.txt
