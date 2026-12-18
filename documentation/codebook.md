# Codebook — final analytical dataset

One row per variable in data/processed/fresno_daily.csv; observed ranges and missing counts computed by scripts/06_codebook.R. Raw definitions: EPA FileFormats.html and NOAA readme.txt; derived definitions were approved by the analyst.

| Variable | Label | Type | Units | Allowed | Missing n (%) | Source | Transformation | Definition source | Observed range / levels |
|---|---|---|---|---|---|---|---|---|---|
| date | Calendar day | Date | ISO date | 2020-01-01 to 2024-12-31 | 0 (0.000%) | EPA Date | ISO calendar date | EPA AirData FileFormats.html; county AQI description | 2020-01-01 to 2024-12-31 |
| aqi | Daily Air Quality Index, Fresno County | integer | AQI points | Nonnegative AQI points | 0 (0.000%) | EPA AQI | Unchanged | EPA AirData FileFormats.html; county AQI description | 29 to 346 |
| aqi_category | EPA AQI category | category | category | Good; Moderate; Unhealthy for Sensitive Groups; Unhealthy; Very Unhealthy; Hazardous | 0 (0.000%) | EPA Category | Unchanged | EPA AirData FileFormats.html; county AQI description | Good; Hazardous; Moderate; Unhealthy; Unhealthy for Sensitive Groups; Very Unhealthy |
| defining_pollutant | Pollutant with highest reported AQI | category | category | Ozone; PM2.5; PM10 | 0 (0.000%) | EPA Defining Parameter | Unchanged | EPA AirData FileFormats.html; county AQI description | Ozone; PM10; PM2.5 |
| sites_reporting | Monitoring sites reporting AQI | integer | sites | Positive integer | 0 (0.000%) | EPA Number of Sites Reporting | Unchanged | EPA AirData FileFormats.html; county AQI description | 8 to 11 |
| tmax_f | Daily high temperature | number | degrees F | Observed weather measurement | 0 (0.000%) | NOAA TMAX | Tenths C /10 *9/5 +32 | NOAA GHCN-Daily readme.txt | 41 to 114.08 |
| tmin_f | Daily low temperature | number | degrees F | Observed weather measurement | 0 (0.000%) | NOAA TMIN | Tenths C /10 *9/5 +32 | NOAA GHCN-Daily readme.txt | 31.1 to 84.02 |
| precip_in | Daily precipitation | number | inches | Nonnegative | 0 (0.000%) | NOAA PRCP | Tenths mm /10 /25.4 | NOAA GHCN-Daily readme.txt | 0 to 2.1614173 |
| wind_mph | Average daily wind speed | number | mph | Nonnegative | 7 (0.383%) | NOAA AWND | Tenths m/s /10 *2.2369362920544 | NOAA GHCN-Daily readme.txt | 0.44738726 to 18.342878 |
| humidity_pct | Average daily relative humidity | integer | percent | 0 to 100 | 4 (0.219%) | NOAA RHAV | Unchanged | NOAA GHCN-Daily readme.txt | 18 to 99 |
| year | Calendar year | integer | year | 2020–2024 | 0 (0.000%) | date | Year from date | Analyst-approved derivation, scripts/05_clean.R | 2020 to 2024 |
| month | Calendar month | integer | month 1–12 | 1 to 12 | 0 (0.000%) | date | Month from date | Analyst-approved derivation, scripts/05_clean.R | 1 to 12 |
| season | Meteorological season | category | category | Winter; Spring; Summer; Fall | 0 (0.000%) | month | Dec-Feb winter; Mar-May spring; Jun-Aug summer; Sep-Nov fall | Analyst-approved derivation, scripts/05_clean.R | Fall; Spring; Summer; Winter |
| weekend | Weekend indicator | binary | 0/1 | 0; 1 | 0 (0.000%) | date | 1 for Saturday/Sunday; 0 otherwise | Analyst-approved derivation, scripts/05_clean.R | 0 to 1 |
| aqi_yesterday | Previous calendar day's AQI | integer | AQI points | Nonnegative AQI points or NA | 1 (0.055%) | aqi | Lag one calendar day; first day NA | Analyst-approved derivation, scripts/05_clean.R | 29 to 346 |
| unhealthy | AQI above 100 indicator | binary | 0/1 | 0; 1 | 0 (0.000%) | aqi | 1 if AQI >100; otherwise 0 | Analyst-approved derivation, scripts/05_clean.R | 0 to 1 |
| rain_day | Measurable precipitation indicator | binary | 0/1 | 0; 1 | 0 (0.000%) | precip_in | 1 if precipitation >0; otherwise 0 | Analyst-approved derivation, scripts/05_clean.R | 0 to 1 |
| wind_band | Daily wind speed band | category | category | Calm (under 5 mph); Light (5 to under 10 mph); Breezy (10 mph or more) | 7 (0.383%) | wind_mph | Under 5; 5 to under 10; 10 or more mph | Analyst-approved derivation, scripts/05_clean.R | Breezy (10 mph or more); Calm (under 5 mph); Light (5 to under 10 mph) |
| tmax_yesterday_f | Previous day's high temperature | number | degrees F | Observed weather or NA | 1 (0.055%) | tmax_f | Lag one calendar day; first day NA | NOAA definition; analyst-approved lag | 41 to 114.08 |
| tmin_yesterday_f | Previous day's low temperature | number | degrees F | Observed weather or NA | 1 (0.055%) | tmin_f | Lag one calendar day; first day NA | NOAA definition; analyst-approved lag | 31.1 to 84.02 |
| precip_yesterday_in | Previous day's precipitation | number | inches | Nonnegative or NA | 1 (0.055%) | precip_in | Lag one calendar day; first day NA | NOAA definition; analyst-approved lag | 0 to 2.1614173 |
| wind_yesterday_mph | Previous day's average wind speed | number | mph | Nonnegative or NA | 8 (0.438%) | wind_mph | Lag one calendar day; first day and missing prior wind NA | NOAA definition; analyst-approved lag | 0.44738726 to 18.342878 |
| humidity_yesterday_pct | Previous day's average relative humidity | integer | percent | 0 to 100 or NA | 5 (0.274%) | humidity_pct | Lag one calendar day; first day and missing prior humidity NA | NOAA definition; analyst-approved lag | 18 to 99 |
