# EDA plan — student approval and expectations pending

The descriptive problem statement asks how Fresno County daily AQI varied in 2020–2024 across time, seasonal/weather conditions and defining pollutants. The plan also examines lagged predictors and data quality as groundwork for the two approved predictive targets. The student must approve the questions, fill in a prediction in their own words for each, and only then run the EDA. No new exploratory analysis has been run for this plan.

| # | Sub-question | Variables | Summary/comparison | Suggested chart form | Link to problem | What I expect (student) | What I found (student) |
|---:|---|---|---|---|---|---|---|
| 1 | How distributed is daily AQI and how often does it exceed 100? | aqi, unhealthy, aqi_category | N, mean, median, quartiles, SD, range, category counts and prevalence | Histogram with threshold | AQI severity and advisory need | | |
| 2 | What are the distributions of the main weather variables? | tmax_f, tmin_f, precip_in, wind_mph, humidity_pct | Valid counts, missing, center/spread, extremes | Small multiple distributions | Weather conditions | | |
| 3 | Which seasons have higher AQI and more days above 100? | season, aqi, unhealthy | Grouped means, medians and rates with denominators | Seasonal boxplots, bars | Seasonal differences | | |
| 4 | When did high-AQI conditions occur across months and years? | date, month, year, aqi, unhealthy | Monthly/yearly mean and rate with counts | Time-series line chart | 2020–2024 time patterns | | |
| 5 | How do defining pollutants vary across seasons and AQI levels? | defining_pollutant, season, unhealthy | Joint counts/rates; pollutant mix among AQI >100 days | Stacked or grouped bars | Dominant pollutant patterns | | |
| 6 | How does AQI vary with daily high and low temperature? | tmax_f, tmin_f, aqi, season | Correlations and temperature-group means by season | Scatter with season color | Numeric weather relationships | | |
| 7 | How does AQI vary by wind speed and wind band? | wind_mph, wind_band, aqi, unhealthy | Correlation, group rate and counts | Scatter or grouped bars | Weather and ventilation | | |
| 8 | Are days with measurable precipitation different from dry days? | rain_day, precip_in, aqi, unhealthy | Group counts, AQI averages and rates | Grouped bars or boxplot | Precipitation patterns | | |
| 9 | How does humidity relate to AQI, including differences across seasons? | humidity_pct, aqi, season | Overall and seasonal correlations; valid N | Scatter/faceted plot | Humidity variability | | |
| 10 | How strongly does air quality persist across consecutive days? | aqi_yesterday, aqi, unhealthy | Correlation, bins and transition percentages | Scatter or transition table | Prior-day predictive evidence | | |
| 11 | Does high temperature combined with low wind correspond to different AQI risks by season? | season, tmax_f, wind_band, aqi, unhealthy | Counts and rates in temperature/wind/season groups; flag N<30 | Faceted heatmap | Three-variable weather/season relationships | | |
| 12 | Are missing weather observations concentrated in certain periods, and do their AQI values differ from complete-weather days? | date, season, aqi, wind_mph, humidity_pct | Missing group counts, examples, AQI means with sample sizes | Table or comparison plot | Data quality and potential bias | | |
 
Correlation matrix required separately under Prompt 6.4: every numeric analytical variable including binary indicators, table plus centered heatmap, pairwise observation counts, and caution about shared derivations and leakage.
