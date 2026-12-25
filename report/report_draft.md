# Fresno County Air Quality: A Descriptive and Predictive Analysis

Working report draft — assembly only. Bracketed annotations are not final report prose. Approved student text is preserved; technical excerpts are identified as supporting documentation. No new analysis or numerical audit.

[Approved visual style for later typesetting: US Letter, 1-inch margins, readable 11-point body text, black body text and restrained blue headings, clean title page with required links, consistently numbered sections, aligned numerical tables with clear headers/units and minimal borders, consistent descriptive captions/source information and page numbering. Preserve all approved R-generated figure designs and palette unchanged. Aim for 10-14 pages before references and appendices; if layout is longer, review spacing and placement without cutting or rewriting approved wording. This is a presentation plan only, not report prose.]

# Title page

Fresno County Air Quality: A Descriptive and Predictive Analysis

Jacob de Sousa | BUAN 314-370

[Confirm final report date. Repository: https://github.com/jacobds0611-OmniAnalyst/buan314-370-project-desousa-redo. Interactive report and recording URLs pending.]

# Executive summary

This project examined air quality in Fresno County from 2020 through 2024 to help air quality management officials better understand and anticipate unhealthy air quality days when public advisories may be needed.

The analysis used 1,827 daily observations from EPA air quality data and NOAA weather data. Overall, 388 days (21.2%) had an AQI above 100. Fall had the highest average AQI at 91.8, while summer had the highest percentage of unhealthy days at 33.3%. Poor air quality also tended to continue into the following day: after an unhealthy day, the next day was unhealthy 65.5% of the time, compared with 9.2% after a day with AQI of 100 or lower.

Two predictive models were developed using yesterday's AQI, yesterday's high temperature, yesterday's wind speed, and the target day's known season. The numerical model explained 63.98% of historical AQI variation. The classification model achieved 86.15% accuracy but missed 200 of 387 unhealthy days in its modeling sample.

These findings suggest previous-day conditions may help officials anticipate air quality problems. However, neither model has been tested on future observations. They should be used as additional planning tools rather than replacements for actual air quality measurements and professional judgment.

# 1. Business problem

Fresno County experiences changes in air quality throughout the year, making it important for local air quality management officials to understand when unhealthy conditions are more likely to occur. This report examines air quality patterns, identifies relationships between air quality and weather conditions, and develops models to predict daily AQI levels and whether AQI will exceed 100. It focuses on the descriptive and predictive problems, while the prescriptive problem is reserved for future analysis.

[Final student-authored statements from proposal.md.]

- Descriptive: An air quality management official needs to understand how daily AQI (AQI points) and the percentage of days with AQI above 100 in Fresno County from 2020–2024 varied by season, weather, and defining pollutant to identify patterns in unhealthy air quality and help plan public advisories.
- Predictive: An air quality management official needs to estimate daily AQI (AQI points) and whether AQI will exceed 100 in Fresno County during 2020–2024, using yesterday's AQI, yesterday's high temperature, yesterday's wind speed, and today's known season at the beginning of each target day to help anticipate when public advisories may be needed. Predictions depend on previous-day measurements being available, which may be delayed or revised.
- Prescriptive: An air quality management official in Fresno County needs to use findings from the 2020–2024 historical analysis to decide which days to issue public air quality advisories to minimize the number of days with AQI above 100 that do not receive an advisory, while working within limited staffing and communication resources. Determining specific resource limits would require additional data, and no optimization will be performed in this project.



# 2. Data

This project combines air quality and weather data for Fresno County from January 1, 2020, through December 31, 2024. The air quality data came from the EPA AirData database, while the weather data came from NOAA's Fresno Yosemite International Airport station. Each observation represents one calendar day, and the two datasets were combined using their dates. The final dataset contains 1,827 daily observations and 23 variables, providing information about air quality, temperature, wind, precipitation and humidity.

[Approved key-variable table plan: build directly from documentation/codebook.csv when typesetting. Include date and season; AQI; unhealthy (AQI above 100); defining pollutant; daily high and low temperatures; precipitation; wind speed; humidity; previous-day AQI, high temperature and wind speed. Columns: variable, description, unit. Full codebook remains Appendix A; source citations are in References and provenance details remain in documentation/data_provenance.md.]

# 3. Preparing the data

The original datasets were filtered to match the project's location and time period. The air quality and weather records were then combined by date. Missing weather measurements were retained rather than removing otherwise usable observations. Additional variables were created to support the descriptive and predictive analysis.

[Approved cleaning table plan: use documentation/wrangling_log.md steps 1-8; group into filtering EPA, filtering NOAA, date join, retaining missing measurements, selecting variables and converting units, and deriving calendar/outcome/group/previous-day variables. Include decision, reason, rows before and after from the existing log. Keep the complete log in Appendix B. The modeling section separately distinguishes the 1,819 fitted observations from the 1,827 retained dataset rows. No new calculations.]

# 4. Exploratory analysis

[All twelve approved EDA interpretations; figure/table identifiers are assembly markers, not final captions. Existing placement plan retained.]

### 1. AQI distribution

I found that most days had moderate air quality, with an average AQI of 78. About 57.8% of days (1,056 out of 1,827) were moderate, while 21.2% (388 out of 1,827) exceeded an AQI of 100. This supported my expectations because I expected most days to have moderate air quality, with a smaller but still concerning percentage of unhealthy days. The results showed that unhealthy air quality was an important issue, even though most days did not exceed an AQI of 100.

[Existing figure: output/figures/eda_01_aqi_distribution.pdf; planned placement: main; supporting output/tables files: eda_01_categories.csv, eda_01_distribution.csv, eda_01_outcomes.csv.]

### 2. Weather patterns

I found that temperatures were much higher during the summer, averaging 98.8°F across 460 days, compared to 60.3°F during the winter across 452 days. Average wind speed was also higher in summer at 7.64 mph across 460 days, compared to 4.23 mph across 449 winter days. Humidity showed the opposite pattern, averaging 35% across 457 summer days and 73% across 452 winter days. This supported my expectations about seasonal weather differences and showed how much weather conditions change throughout the year.

[Existing figure: output/figures/eda_02_weather_by_season.pdf; planned placement: appendix; supporting output/tables files: eda_02_weather_distributions.csv.]

### 3. Seasonal air quality

I found that summer and fall had the worst air quality overall, while spring had the best. Fall had the highest average AQI at 91.8 across 455 days, while summer had the highest percentage of unhealthy days at 33.3% (153 out of 460 days). Spring had an average AQI of 55.7 and only 4.8% unhealthy days (22 out of 460). This supported my expectations that summer and fall would have the worst air quality and spring would have the best. Interestingly, when the 11 extreme AQI days were temporarily removed, summer overtook fall in average AQI, suggesting that a small number of extreme days influenced fall's overall average.

[Existing figure: output/figures/eda_03_seasonal_outcomes.pdf; planned placement: main; supporting output/tables files: eda_03_season.csv.]

### 4. Monthly and yearly trends

I found that September was the worst month for air quality, with an average AQI of 103 and 43.3% unhealthy days (65 out of 150). March had the best results, with an average AQI of 48.4 and zero unhealthy days across 155 observations. This supported my expectation that summer and early fall would have worse air quality, although September actually had the worst results. The yearly results showed that the percentage of unhealthy days declined each year from 2020 through 2023, falling from 27.0% in 2020 (99 out of 366 days) to 22.5% in 2021 (82 out of 365), 19.2% in 2022 (70 out of 365), and 15.9% in 2023 (58 out of 365). However, the percentage increased again to 21.6% in 2024 (79 out of 366). This showed that air quality improved over the first four years before getting worse again in 2024. The yearly pattern was an additional finding rather than something I had specifically predicted.

[Existing figure: output/figures/eda_04_month_and_year.pdf; planned placement: main; supporting output/tables files: eda_04_month.csv, eda_04_year_month.csv, eda_04_year.csv.]

### 5. Dominant pollutants

I found that ozone was the main pollutant during the summer, accounting for 85% of summer days (391 out of 460). During winter, PM2.5 was the main pollutant on 90% of days (407 out of 452). Looking specifically at unhealthy days, ozone was the defining pollutant on 229 out of 388 days, or 59.0%. This showed that the type of pollution affecting air quality changes depending on the season and that ozone played a major role in unhealthy air quality across the dataset. My expectations about wildfire smoke, factories, and farming were partly related to this, but the data identifies the pollutants rather than where they come from.

[Existing figure: output/figures/eda_05_pollutant_by_season.pdf; planned placement: main; supporting output/tables files: eda_05_pollutant.csv, eda_05_season_pollutant.csv.]

### 6. Temperature

I found a positive relationship between daily high temperatures and AQI, with a correlation of 0.405 across 1,827 observations. Daily low temperatures also had a positive relationship with AQI, with a correlation of 0.340 across 1,827 observations. This means that warmer days generally tended to have worse air quality. This supported my original expectation, although temperature alone does not explain all the changes in AQI.

[Existing figure: output/figures/eda_06_temperature_and_aqi.pdf; planned placement: appendix; supporting output/tables files: eda_06_high_temperature_groups.csv, eda_06_temperature_correlations.csv.]

### 7. Wind speed

I found that calm days had an average AQI of 87.3 across 771 days, with 25.8% being unhealthy (199 out of 771). Light-wind days averaged 75.3 AQI across 891 days, with 21.1% unhealthy (188 out of 891). Breezy days had a much lower average AQI of 48.8 across 158 days, with only 0.6% being unhealthy (1 out of 158). This supported my expectation that wind speed would be related to air quality. Days with stronger winds generally had better air quality, while calm days had worse results. Wind may help disperse pollution, but this analysis shows an association rather than proving that wind directly caused the difference.

[Existing figure: output/figures/eda_07_wind_and_aqi.pdf; planned placement: main; supporting output/tables files: eda_07_wind_band.csv, eda_07_wind_correlations.csv.]

### 8. Precipitation

I found that dry days had an average AQI of 81.6 across 1,632 days, compared to 47.6 across 195 rainy days. Only 2 out of 195 rainy days were considered unhealthy, compared to 386 out of 1,632 dry days. This strongly supported my expectation that rainy days would generally have better air quality. Rain may help remove particles from the air, but these results show an association between rainy conditions and lower AQI rather than proving that rain directly caused the improvement.

[Existing figure: output/figures/eda_08_rain_and_aqi.pdf; planned placement: appendix; supporting output/tables files: eda_08_rain.csv.]

### 9. Humidity

I found a negative relationship between humidity and AQI overall, with a correlation of -0.274 across 1,823 observations. The relationship was strongest during spring (-0.545), followed by fall (-0.365), summer (-0.251), and winter (-0.058). This partly supported my expectations because I expected humidity to have some relationship with air quality, although I wasn't sure which direction it would go. The results showed that the relationship was much stronger during certain seasons than others.

[Existing figure: output/figures/eda_09_humidity_by_season.pdf; planned placement: appendix; supporting output/tables files: eda_09_humidity_correlations.csv.]

### 10. Previous-day AQI

I found a strong positive relationship between yesterday's AQI and today's AQI, with an overall correlation of 0.785 across 1,826 observations. Fall had the strongest seasonal relationship at 0.778, followed by winter at 0.723, summer at 0.716, and spring at 0.677. I also found that after an unhealthy day, the following day was unhealthy 65.5% of the time (254 out of 388). In comparison, after a day with an AQI of 100 or lower, the following day was unhealthy only 9.2% of the time (133 out of 1,438). This supported my expectation that air quality problems can continue across multiple days. It also showed that yesterday's AQI could be a useful indicator of today's air quality.

[Existing figure: output/figures/eda_10_previous_aqi.pdf; planned placement: main; supporting output/tables files: eda_10_lag_correlations_season.csv, eda_10_lag_correlations.csv, eda_10_transitions.csv.]

### 11. Combined weather conditions

I found that hot and calm days during the fall had particularly poor air quality. Across 84 days, the average AQI was 130.8, and 77.4% of those days (65 out of 84) exceeded an AQI of 100. For comparison, hot but not calm days averaged 104.7 AQI across 49 days, with 49.0% unhealthy, while calm but cooler days averaged 90.7 AQI across 211 days, with 25.1% unhealthy. The hot but not calm group includes days with wind speeds of at least 5 mph, so it does not necessarily mean those days were breezy. I also found that hot and calm summer days had an average AQI of 125.8, with 70.0% unhealthy (14 out of 20 days). However, this summer group had a relatively small sample size, so those results should be interpreted with caution. Overall, these findings supported my expectation that high temperatures combined with low wind speeds would be associated with worse air quality.

[Existing figure: output/figures/eda_11_heat_wind_season.pdf; planned placement: main; supporting output/tables files: eda_11_extreme_sensitivity_check.csv, eda_11_extreme_sensitivity_gaps.csv, eda_11_fall_exclusive_groups.csv, eda_11_heat_wind_season.csv, eda_11_month_composition_check.csv, eda_11_persistence_check.csv.]

#### Approved alternative explanations

## Alternative Explanation 1 — Pollution Persistence

I found that pollution persistence may help explain some of the poor air quality on hot and calm days during the fall. Hot and calm days were more likely to follow an unhealthy day, with 67.9% (57 out of 84) following a day when the AQI was above 100, compared with 23.2% (49 out of 211) of calm but cooler days. However, hot and calm days still had worse air quality when I separated the results based on the previous day's AQI. When yesterday's AQI was 100 or lower, hot and calm days started with an average AQI of 77.8, compared with 79.1 for hot but not calm days, but today's average AQI was 108.6 compared with 88.1. When yesterday's AQI was above 100, hot and calm days also started at a similar AQI to calm but not hot days (143.1 compared with 143.4), but still had a higher average AQI today (141.4 compared with 135.6). This suggests that previous-day air quality may explain part of the pattern, but it does not fully explain why hot and calm days had worse results. I should also be cautious about the first comparison because it included only 27 hot-and-calm observations and 18 hot-but-not-calm observations. Overall, pollution persistence is a possible partial explanation, but these results show an association rather than proving that previous pollution or weather caused the differences.

## Alternative Explanation 2 — Differences Within the Fall Season

I found that differences between the months may help explain some of the poor air quality on hot and calm days during the fall. All hot and calm days occurred in September (59.5%) or October (40.5%), while 54.0% of calm but cooler days occurred in November, when air quality was generally better. However, September timing alone does not explain the pattern because 95.9% of hot but not calm days also occurred in September, yet that group had better overall air quality than the hot and calm group. Hot and calm days still had poor air quality when looking at individual months. In October, hot and calm days had an average AQI of 136.3, with 88.2% of days being unhealthy. In comparison, calm but cooler days averaged 86.0 AQI, with only 21.7% being unhealthy. September had slightly different results because calm but cooler days actually had a higher average AQI (132.4) than hot and calm days (127.1), although hot and calm days had a higher percentage of unhealthy days (70.0% compared with 35.7%). There were no hot and calm or hot but not calm days in November, so I could not compare those groups across all three months. I also need to be cautious because some of the monthly groups were very small, especially the 14 calm but cooler days in September and just 2 hot but not calm days in October. Overall, monthly timing may explain part of the original pattern, but it does not fully explain the poor air quality observed on hot and calm days. These results show an association, not proof that weather caused the differences.

## Alternative Explanation 3 — Extreme AQI Values

I found that extreme AQI days helped explain some of the differences in air quality between the weather groups during the fall. When I temporarily removed days with an AQI above 200, the hot and calm group decreased from 84 to 80 observations, and its average AQI dropped from 130.8 to 124.9. Its median AQI also decreased from 126 to 122. The difference between hot and calm days and hot but not calm days decreased from 26.2 to 20.3 points. However, hot and calm days still had the highest average AQI after removing these extreme days. The percentage of unhealthy days also changed very little, going from 65 out of 84 days (77.4%) to 61 out of 80 days (76.3%). Four extreme observations were also removed from the calm but not hot group, while none were removed from the hot but not calm group. This suggests that extreme AQI values made some of the differences larger, but they did not drive the overall pattern. These observations were real recorded days, not necessarily errors, so removing them was only a way to test how sensitive the results were to unusually high AQI values.

[Supporting tables: eda_11_persistence_check.csv, eda_11_month_composition_check.csv, eda_11_extreme_sensitivity_check.csv, eda_11_extreme_sensitivity_gaps.csv.]

### 12. Missing and unusual values

I found that seven wind measurements and four humidity measurements were missing from the dataset. I also identified 11 days with AQI values above 200, with nine of those extreme days occurring in 2020. When I temporarily excluded the 11 extreme AQI days, the average AQI decreased from 78.01 to 76.94, while the percentage of unhealthy days decreased from 21.24% to 20.76%. This showed that extreme values influenced some of the overall results, but the changes were relatively small. The overall seasonal patterns remained similar, although summer overtook fall in average AQI after removing the extreme days.

[Existing figure: output/figures/eda_12_extreme_and_missing.pdf; planned placement: appendix; supporting output/tables files: eda_12_correlation_sensitivity.csv, eda_12_extreme_dates.csv, eda_12_extreme_sensitivity.csv, eda_12_missing_dates.csv, eda_12_missing_weather.csv.]

### Correlation matrix

The correlation matrix shows that yesterday's AQI had the strongest relationship with today's AQI among the eligible numerical predictors, with a correlation of 0.785. This shows that air quality tends to carry over from one day to the next. Today's high temperature also had a positive relationship with AQI (0.405), while wind speed had a negative relationship (-0.330). Humidity and precipitation also had negative relationships, but they were weaker.

The matrix also helped explain which variables were useful for the models. Yesterday's high temperature and yesterday's humidity had a strong negative relationship (-0.871), meaning they tended to move in opposite directions. High and low temperatures were also strongly related (0.935). Since some weather variables provided overlapping information, humidity was left out of the models. Overall, these results helped guide predictor selection, but correlation does not prove that one variable causes another.

[Approved placement: existing correlation_heatmap_report.pdf at the end of the main EDA section beside the approved correlation interpretation, as the professor requires. Existing detailed correlation_matrix.csv, correlation_matrix_labeled.csv and correlation_pair_counts.csv remain in supplementary figures and tables, referenced here. Preserve the original heat map and numerical values.]

# 5. Predictive models

| Predictor | Information available in principle at beginning of target day | Units |
|---|---|---|
| aqi_yesterday | Previous calendar day's AQI, subject to actual publication timing | AQI points |
| tmax_yesterday_f | Previous calendar day's observed daily high | F |
| wind_yesterday_mph | Previous calendar day's observed average wind speed | mph |
| season | Target day's known meteorological season | Categorical |

Previous-day AQI was selected because it had the strongest eligible numerical association with both outcomes (r = 0.785 with AQI and 0.621 with unhealthy status). Yesterday's high temperature was positively related to both (0.367 and 0.333), and yesterday's wind speed was negatively related to both (-0.339 and -0.206). Season was selected because average AQI and the percentage of unhealthy days differed substantially by season. All four inputs are known in principle at the start of the target day, subject to reporting delays. Humidity was excluded because it strongly overlapped with temperature; precipitation had weaker relationships with the outcomes.

Spring is the reference season because it had the lowest descriptive mean AQI and unhealthy share. The three other seasonal coefficients compare to that reference, holding other predictors fixed. Actual availability of previous-day finalized EPA/NOAA data at prediction time is not established; historical archives may be delayed or revised, so this is a retrospective approximation rather than proof of operational forecast feasibility. Same-day AQI, AQI category, unhealthy target, defining pollutant, monitoring counts and same-day observed weather are excluded as predictors.

Model sample: both targets have zero missing values, season has zero missing, lagged AQI and lagged high temperature each have one missing, lagged wind has eight missing. Both models use the same complete cases: 1,819/1,827 (99.56%) observations usable, eight exclusions. Jan 1, 2020 lacks all three previous-day values because the data start there; the other seven exclusions are due solely to missing previous-day wind on target dates 2023-01-15, 2023-01-16, 2023-01-19, 2023-03-18, 2023-05-04, 2023-05-13, 2023-05-14. All dates and all 23 variables remain in the original processed CSV. No imputation. Both models were fitted and evaluated only on historical observations; future forecasting accuracy has not been established.

## Numerical AQI regression

Fitted equation (rounded for display; full precision in the coefficients table):

Predicted AQI = 17.469602 + 0.664196 * prior AQI + 0.185592 * prior high (F) - 1.785615 * prior wind (mph) + season adjustment (Spring 0, Winter 3.501452, Summer 8.573935, Fall 6.328664).

| Fit measure | Value |
|---|---:|
| N | 1819 |
| R-squared | 0.639790 |
| Adjusted R-squared | 0.638598 |
| In-sample RMSE (AQI points) | 21.244939 |
| In-sample mean absolute error (AQI points) | 15.031288 |

[Bindings: model_aqi_coefficients.csv, model_aqi_metrics.csv, model_aqi_equation_check.csv, model_aqi_predictions.csv. Existing figures: model_aqi_predicted_vs_actual.pdf (main numerical regression section); model_aqi_residuals.pdf (supplementary figures section, referenced here). Placement approved; retain existing figure designs, captions, numbering references and student interpretations.]

**1. R²**

The R² of 63.98% means the model explains about 64% of the differences in daily AQI across the 1,819 historical observations used to fit it. I think this shows that the four predictors are useful for understanding changes in air quality. However, about 36% of the variation remains unexplained. This does not mean the model will explain 64% of future AQI.

**2. RMSE**

The RMSE of 21.24 means the model's prediction errors are measured at about 21 AQI points, with larger errors having more influence on this measurement. The mean absolute error is 15.03 AQI points, which represents the average size of the absolute prediction errors. Together, these measurements show that the model provides useful estimates but can still make noticeable mistakes.

**3. Coefficients**

Yes, all four predictors supported my original expectations. Higher AQI and higher temperatures from the previous day were associated with higher predicted AQI, while stronger previous-day winds were associated with lower predicted AQI. Winter, summer, and fall all had higher estimated AQI than spring. These relationships account for the other predictors in the model. Winter's difference from spring was less statistically convincing than the other seasonal differences.

**4. Diagnostic figures**

The diagnostic figures show that the model has difficulty predicting some days with extremely poor air quality. One example is September 13, 2020, when the actual AQI was 346 but the model predicted 165.88. The residual plot also suggests that prediction errors become more spread out when predicted AQI is higher. This makes me concerned that the model may be less reliable on the days when accurate predictions matter most.

**5. Strengths and limitations**

I think the model's main strength is that it uses information from the previous day to estimate today's air quality and explains a meaningful amount of the variation in AQI. However, I would not want to rely on it by itself when deciding whether to issue a public air quality advisory. It can underestimate extremely unhealthy days, and its predictions have not yet been tested on future observations. Also, finalized measurements from the previous day might not always be available early enough for morning decisions. I would use it as one source of information rather than the only basis for a decision.

## Linear probability model

Fitted equation (coefficients rounded here only; full estimates saved):

Fitted probability = -0.450022002 + 0.006363349 * prior AQI + 0.002722321 * prior high (F) - 0.008643438 * prior wind (mph) + season adjustment (Spring 0; Winter -0.009417459; Summer +0.009384173; Fall +0.005788565).

| Metric | Result |
|---|---:|
| N used | 1,819 |
| Observed yes share | 387/1,819 = 21.275426% |
| Average raw fitted probability | 0.2128 |
| R-squared | 0.39574561444391 |
| Minimum fitted value | -0.230095375046527 |
| Maximum fitted value | 1.97725015229335 |
| Below zero | 372/1,819 = 20.45% |
| Above one | 14/1,819 = 0.77% |
| Outside [0,1] | 386/1,819 = 21.22% |
| Correct classifications at 0.5 | 1,567/1,819 = 86.15% |
| Majority class (always no) accuracy | 1,432/1,819 = 78.72% |
| True-positive rate | 187/387 = 48.32% |
| True-negative rate | 1,380/1,432 = 96.37% |

| Actual | Predicted no | Predicted yes | Total |
|---|---:|---:|---:|
| No | 1380 | 52 | 1432 |
| Yes | 200 | 187 | 387 |

[Bindings: model_lpm_coefficients.csv, model_lpm_metrics.csv, model_lpm_confusion.csv, model_lpm_predictions.csv. Existing figure: model_lpm_probabilities_by_actual.pdf (main linear probability model section). Placement approved; retain existing figure design, captions, numbering references and student interpretations.]

**1. R²**

The R² of 39.57% means the model explains about 40% of the variation in whether a day is unhealthy or not across the 1,819 observations. This suggests the four predictors provide some useful information, but a considerable amount of the variation remains unexplained. It also does not mean the model is 40% accurate.

**2. Accuracy**

The model's classification accuracy is 86.15%, which is higher than the baseline accuracy of 78.72%. This means the model correctly classified more days than simply predicting that every day would have an AQI of 100 or lower. However, overall accuracy does not tell the whole story because the model still misses more than half of the actual unhealthy days.

**3. Coefficients**

Most of the coefficients supported my original expectations. Higher AQI and higher temperatures from the previous day were associated with a greater probability of an unhealthy day, while stronger winds were associated with a lower probability. Summer and fall also had positive coefficients compared with spring. However, winter had a small negative coefficient, which went against my expectation. These relationships account for the other predictors in the model, and the seasonal differences were relatively small and statistically uncertain.

**4. Classification errors**

Missing 200 of the 387 unhealthy days concerns me because the model classified those days as having an AQI of 100 or lower using the 0.5 probability cutoff, even though the actual AQI exceeded 100. As an air quality management official, this could lead to not issuing an advisory when one may have been needed. Even though the overall accuracy is fairly high, missing these unhealthy days is an important weakness.

**5. Model limitations**

The model produced 386 predictions outside the valid probability range, representing 21.22% of the modeling sample. This means some estimates were below 0% or above 100%, even though probabilities should fall between those values. It makes the model less practical to use directly for predicting the chance of an unhealthy day. Also, its 86.15% classification accuracy is based on the historical observations used to fit the model, not verified performance on future days.

[Separate student decision comment retained for context, not proposed as final prose.]

im tempted to keep this model but just documeant its limitations as its overall accuracy is useful, but missing more than half of actual unhealthy days and producing out-of-range probabilities make it unsuitable as a standalone advisory tool

## Quantitative slope comparisons

1. Yesterday's AQI increases by 10 points

Holding the other predictors constant, the numerical model predicts today's AQI will increase by about 6.64 points. The linear probability model estimates that the chance of an unhealthy day increases by about 6.36 percentage points.

2. Yesterday's high temperature increases by 10°F

The numerical model predicts today's AQI will increase by about 1.86 points. The linear probability model estimates that the chance of an unhealthy day increases by about 2.72 percentage points.

3. Yesterday's wind speed increases by 5 mph

The numerical model predicts today's AQI will decrease by about 8.93 points. The linear probability model estimates that the chance of an unhealthy day decreases by about 4.32 percentage points.

4. Summer compared with spring

Holding the other predictors constant, the numerical model predicts an AQI about 8.57 points higher in summer than in spring. The linear probability model estimates that the chance of an unhealthy day is about 0.94 percentage points higher in summer.

**Scope of comparisons:** all four comparisons, including temperature and wind, hold all other predictors constant. The comparisons use the full-precision coefficients. The small summer LPM estimate remains statistically uncertain as documented earlier. Association only; no causal or future-performance claim.

## Hypothetical scenarios

| Case | Previous AQI | Previous high F | Previous wind mph | Target season | Predicted AQI | Raw fitted probability |
|---|---:|---:|---:|---|---:|---:|
| Lower-concern morning | 50 | 70 | 7 | Spring | 51.17 | -0.001796148 |
| Potentially concerning hot day | 100 | 100 | 4 | Summer | 103.88 | 0.433355429 |
| Continued poor air quality | 150 | 95 | 3 | Fall | 135.70 | 0.742959124 |

[Source: model_case_predictions.csv; model_case_equation_check.csv and model_case_predictor_ranges.csv supporting evidence.]

**1. Case 1 — Negative probability estimate**

The negative probability estimate of -0.18% shows one of the limitations of the linear probability model. Probabilities cannot actually be negative, so this prediction is not realistic or usable as an actual probability. It shows that even though the model can provide estimates, some of its predictions fall outside the valid probability range.

**2. Case 2 — Disagreement between the models**

The disagreement between the models is important because the numerical model predicts an AQI of 103.88, which is above the unhealthy threshold of 100. However, the linear probability model estimates a 43.34% chance of an unhealthy day, which is below the 50% cutoff. This means the models give different signals about the same conditions. As an air quality management official, I would be cautious about making an advisory decision based on either prediction alone.

**3. Case 3 — Higher concern**

Both models suggest that Case 3 has a higher risk of unhealthy air quality. The numerical model predicts an AQI of 135.70, while the linear probability model estimates a 74.30% chance of exceeding an AQI of 100. Since both results point toward worse air quality, this scenario gives a stronger warning than the other two. However, neither prediction guarantees what the actual AQI will be.

**4. Overall — Using the predictions for advisory decisions**

I would use both models as additional information when considering whether to issue a public air quality advisory, rather than relying entirely on either one. The predictions can help identify situations that deserve more attention, but the limitations of both models mean they should not replace actual air quality measurements or other available information. When the models disagree, like in Case 2, I would be especially cautious before making a decision.

# 6. Findings and recommendations

The analysis showed that unhealthy air quality is a recurring issue in Fresno County. About 21.2% of the days in the dataset had an AQI above 100. Air quality was generally worse during the summer and fall, with hot and calm conditions also being associated with higher AQI levels. Ozone was the defining pollutant on 85% of summer days, while PM2.5 was the defining pollutant on approximately 90% of winter days. Another important finding was that unhealthy air quality often continued into the following day.

The predictive models added another way to understand and anticipate air quality conditions. The numerical model explained 63.98% of historical AQI variation, while the linear probability model achieved 86.15% accuracy on the historical observations. However, the linear probability model missed 200 unhealthy days, and neither model has been tested on future observations. This means their predictions should not be treated as guarantees.

Based on these findings, I recommend that Fresno County pay closer attention to air quality during the summer and fall, especially after an unhealthy AQI day. The models could also be used as additional tools to help officials recognize potentially concerning conditions. However, officials should continue relying on actual air quality measurements and their professional judgment when making decisions about public advisories.

# 7. Limitations

There are several limitations to consider when looking at the results of this analysis. First, the dataset only covers Fresno County from 2020 through 2024, so the findings may not represent other locations or future years. The weather information came from Fresno Yosemite International Airport, meaning conditions could be different in other parts of the county. Also, county AQI represents the highest valid reported reading and does not necessarily reflect the air quality experienced by every neighborhood. Some weather measurements were missing, which reduced the number of observations available for the models.

The predictive models also had limitations. The numerical model had an RMSE of 21.24 AQI points, meaning its predictions sometimes differed considerably from actual AQI values, especially on extremely unhealthy days. The linear probability model missed 200 of the 387 unhealthy days and produced some predictions outside the valid probability range. This shows that neither model should be relied on by itself.

Another limitation is that both models were evaluated using the same historical observations used to develop them. Neither was tested on future data, so their actual forecasting performance is still unknown. Additionally, previous-day measurements may not always be available early enough for advisory decisions.

Finally, the analysis identified relationships between weather and air quality but did not prove that weather conditions caused unhealthy air. The dataset also did not establish the specific sources of pollution. These limitations should be considered when using the findings to plan public advisories.

# 8. Next steps

In BUAN 381, this project could be improved by testing the models on newer observations that were not used to build them. This would help determine whether the models can accurately predict unhealthy air quality days using information they have not already seen. Another improvement would be comparing the current classification model with logistic regression. Logistic regression produces probability estimates between 0% and 100%, which would address the issue of the current model producing estimates outside that range. Future models should also focus on identifying more unhealthy days, since the current model missed 200 of the 387 unhealthy days in the historical modeling sample.

Additional years of AQI and weather data could help determine whether the patterns found in this project continue over time. Data from more weather stations could provide a better understanding of air quality conditions across Fresno County instead of relying mainly on one location. Future work could also examine wildfire, industrial, and agricultural emissions information to better understand possible pollution sources.

For the prescriptive problem, historical advisory records and information about staffing and communication resources would be needed to evaluate which days should receive public advisories. This could help Fresno County officials make better-informed decisions about when advisories are needed and what resources are available.

An air quality management official in Fresno County needs to use findings from the 2020–2024 historical analysis to decide which days to issue public air quality advisories to minimize the number of days with AQI above 100 that do not receive an advisory, while working within limited staffing and communication resources. Determining specific resource limits would require additional data, and no optimization will be performed in this project.

# References

[Existing data citations from data_provenance.md; bibliography formatting deferred.]

Suggested dataset citation: U.S. Environmental Protection Agency (EPA), Air Quality System (AQS), AirData: Daily AQI by County, annual extracts for 2020-2024, Fresno County, California (state 06, county 019), https://aqs.epa.gov/aqsweb/airdata/download_files.html . Exact files and checksums are in the original manifest; original retrieval date UNVERIFIED. The permission FAQ does not prescribe a particular citation format. Distinguish the author's derived analysis from official EPA data.

Dataset citation (publisher-preferred bibliographic details): Menne, M. J., Durre, I., Korzeniewski, B., McNeill, S., Thomas, K., Yin, X., Anthony, S., Ray, R., Vose, R. S., Gleason, B. E., and Houston, T. G. (2012). Global Historical Climatology Network - Daily (GHCN-Daily), Version 3. NOAA National Climatic Data Center. Subset: USW00093193, Fresno Yosemite International station CSV; project analysis period 2020-2024. https://doi.org/10.7289/V5D21VHZ . Original access date and exact daily build/version UNVERIFIED. Documentation version 3.35 was viewed on 2026-12-17; this does not establish the archived data build.

Accompanying methods article: Menne, M. J., Durre, I., Vose, R. S., Gleason, B. E., and Houston, T. G. (2012). An Overview of the Global Historical Climatology Network-Daily Database. Journal of Atmospheric and Oceanic Technology, 29, 897-910. https://doi.org/10.1175/JTECH-D-11-00103.1 .

# Supplementary figures and tables

[Approved organization: place supplementary material after References and before Appendices A-C. Include existing EDA figures eda_02_weather_by_season.pdf, eda_06_temperature_and_aqi.pdf, eda_08_rain_and_aqi.pdf, eda_09_humidity_by_season.pdf, eda_12_extreme_and_missing.pdf; detailed correlation matrix and pairwise counts from correlation_matrix.csv, correlation_matrix_labeled.csv and correlation_pair_counts.csv; model_aqi_residuals.pdf, referenced from the main numerical regression section. The report-sized heat map belongs at the end of the main EDA section. Preserve existing figures, source tables and student interpretations. Appendix A remains Codebook, Appendix B Wrangling log, Appendix C AI-use statement and the report ends with Appendix C.]

# Appendix A. Codebook

[Existing complete codebook from documentation/codebook.md; use codebook.csv for final formatting.]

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

# Appendix B. Wrangling log

# Wrangling log

Only the scope and join below have been approved and executed. No rows with missing weather were removed; no values imputed. All source checksums were verified first.

| Step | Approved change | Reason | Rows before | Rows after | Script |
|---|---|---|---:|---:|---|
| 1 | Select Fresno County from five annual nationwide EPA files | Project geography and years | 1631727 | 1827 | scripts/03_join.R |
| 2 | Select station USW00093193 and 2020-2024 weather | Match AQI scope | 30291 | 1827 | scripts/03_join.R |
| 3 | One-to-one left join on calendar date; retain all AQI dates and missing weather | Preserve valid AQI observations and available weather | 1827 | 1827 | scripts/03_join.R |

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

# Appendix C. AI-use statement

AI tools, including ChatGPT and Claude, were used throughout this project. ChatGPT assisted with writing and running R scripts, data analysis, generating figures and tables, documentation, and reviewing interpretations. Claude was used as a sounding board to discuss analytical concepts, think through project decisions, and improve my understanding of the material. Claude also independently reviewed and checked the completed redo project; its review included numerical findings, predictor timing, reproducibility, interactive report behavior, and assignment compliance. The reported independent audit informed the final corrections.

I was responsible for selecting the project topic, developing the research questions and expectations, reviewing the analytical process, and writing and approving the final interpretations and recommendations. I also independently checked six selected descriptive statistics using Excel. AI-generated work was reviewed throughout the project, and the prompt log documents the assistance and review process.
