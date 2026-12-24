# Predictive model plan - Prompt 8.1

Date: 2026-12-22. Analyst: Jacob de Sousa. Decision-maker: Fresno County air quality management official.

Status: Part 8 complete (Prompts 8.1 through 8.5). Both models accepted for analysis with documented limitations on 2026-12-22. All scenario calculations and analyst interpretations verified and finalized. Part 9 replication package identified as next; implementation not yet started.

## Targets and prediction timing

Working predictive statement from documentation/proposal.md: At the beginning of each target day, estimate Fresno County daily AQI (points) and whether it exceeds 100 using previous-day AQI/weather and known calendar data, to anticipate days that may warrant public advisories.

Use ordinary least squares for the numeric target aqi (AQI points) and for unhealthy (linear probability model; 1 if AQI >100, otherwise 0). Both models use exactly the same approved four predictors. No feature selection, transformations of numeric predictors, data splitting, imputation, or fitting before student expectations are supplied and reviewed.

## Candidate evidence examined before fitting

Source: output/tables/correlation_matrix.csv and correlation_pair_counts.csv; season evidence: eda_03_season.csv. Pearson r is a marginal association, not a fitted partial effect. Season is categorical, not an ordered numeric score.

| Candidate | r with AQI | r with unhealthy | Paired N for each target | Decision |
|---|---:|---:|---:|---|
| aqi_yesterday | 0.785 | 0.621 | 1826 | Approved |
| tmax_yesterday_f | 0.367 | 0.333 | 1826 | Approved |
| wind_yesterday_mph | -0.339 | -0.206 | 1819 | Approved |
| humidity_yesterday_pct | -0.244 | -0.223 | 1822 | Excluded by analyst: strong relationship with high temperature |
| precip_yesterday_in | -0.192 | -0.108 | 1826 | Excluded by analyst: weaker marginal association |
| season | Group means below | Group proportions below | 1827 total | Approved categorical predictor |

Season group evidence (all dates, not just model-eligible rows): Winter mean 74.3, 66/452 unhealthy (14.6%); Spring mean 55.7, 22/460 (4.8%); Summer mean 90.3, 153/460 (33.3%); Fall mean 91.8, 147/455 (32.3%).

Yesterday's high temperature and humidity: r = -0.871 (N=1822), and high/low temperature: r = 0.935 (N=1826); flag absolute correlation above 0.8. For the chosen three numeric predictors, paired correlations are 0.406 (prior AQI vs high temperature, N=1826), -0.330 (prior AQI vs wind, N=1819), and 0.279 (prior high temperature vs wind, N=1819), none above 0.8 in absolute value. A single Pearson r for unordered season is not appropriate. Seasonal patterns and temperature may overlap; fitted effects will be conditional on other predictors.

## Locked predictor set and sample

| Predictor | Information available in principle at beginning of target day | Units |
|---|---|---|
| aqi_yesterday | Previous calendar day's AQI, subject to actual publication timing | AQI points |
| tmax_yesterday_f | Previous calendar day's observed daily high | F |
| wind_yesterday_mph | Previous calendar day's observed average wind speed | mph |
| season | Target day's known meteorological season | Categorical |

Use season as a factor with one reference category; Spring confirmed by the analyst because it had the lowest descriptive mean and unhealthy share. The three other seasonal coefficients compare to that reference, holding other predictors fixed. Actual availability of previous-day finalized EPA/NOAA data at prediction time is not established; historical archives may be delayed or revised, so this is a retrospective approximation rather than proof of operational forecast feasibility. Same-day AQI, AQI category, unhealthy target, defining pollutant, monitoring counts and same-day observed weather are excluded as predictors.

Read-only R complete-case verification on 2026-12-22: both targets have zero missing values, season has zero missing, lagged AQI and lagged high temperature each have one missing, lagged wind has eight missing. The complete-case masks for both target-plus-predictors sets are identical: 1,819/1,827 (99.56%) observations usable, eight exclusions. Jan 1, 2020 lacks all three previous-day values because the data start there; the other seven exclusions are due solely to missing previous-day wind on target dates 2023-01-15, 2023-01-16, 2023-01-19, 2023-03-18, 2023-05-04, 2023-05-13, 2023-05-14. All dates and all 23 variables remain in the original processed CSV. No imputation. Later fit both on the identical complete cases, and verify N again. In-sample fit/evaluation only as instructed; cannot establish out-of-sample forecast accuracy; report limitations and out-of-range LPM predictions.

## Analyst expectations before fitting (submitted 2026-12-22, verbatim)

**1. Yesterday's AQI**

I expect that when yesterday's AQI is higher, today's AQI will also tend to be higher. I also expect a higher chance of an unhealthy day when the previous day had poor air quality. I think this is because air quality problems can continue across multiple days instead of clearing up overnight.

**2. Yesterday's high temperature**

I expect that higher temperatures yesterday will be associated with higher AQI today and a greater chance of an unhealthy day. I think hotter conditions can contribute to worse air quality, while cooler conditions may be associated with better air quality.

**3. Yesterday's wind speed**

I expect that stronger winds yesterday will be associated with lower AQI today and a lower chance of an unhealthy day. I think wind can help move polluted air away, while weaker winds may allow pollution to remain in an area.

**4. Season**

I expect summer and fall to have higher AQI and a greater chance of unhealthy air quality than spring. I also expect winter to be worse than spring, but potentially better than summer and fall. Spring is my reference season because it had the lowest average AQI and the lowest percentage of unhealthy days in the descriptive analysis.

## Review

All four expectations name the anticipated direction for both outcomes and provide a rationale before model fitting. Expected coefficient signs: prior AQI positive, prior high temperature positive, prior wind negative, winter/summer/fall positive versus Spring. Ranking winter below summer and fall is a secondary expectation, not a separate predictor. Coefficients will be interpreted conditional on the other approved predictors; marginal EDA differences may change after adjustment and causal mechanisms are hypotheses, not proven by these regressions.

At the close of Prompt 8.1, no models were fitted and no model output or figures had been generated. Prompt 8.2 approval was subsequently received on 2026-12-22.

## Prompt 8.2 - Initial numeric AQI regression (2026-12-22)

Analyst explicitly approved the numerical AQI model only and requested review before accepting it. R script: scripts/15_aqi_regression.R (run from repository root). Ordinary least squares, four locked predictors, Spring reference, three season indicator coefficients. No changes to data, no imputation, no split, no fitting of the binary target. Both target-plus-predictor complete-case masks again confirmed identical, 1,819/1,827; eight excluded (first day lacks previous-day measures; seven lack previous-day wind). Dates and reasons in output/tables/model_aqi_exclusions.csv.

Fitted equation (rounded for display; full precision in the coefficients table):

Predicted AQI = 17.469602 + 0.664196 * prior AQI + 0.185592 * prior high (F) - 1.785615 * prior wind (mph) + season adjustment (Spring 0, Winter 3.501452, Summer 8.573935, Fall 6.328664).

| Fit measure | Value |
|---|---:|
| N | 1819 |
| R-squared | 0.639790 |
| Adjusted R-squared | 0.638598 |
| In-sample RMSE (AQI points) | 21.244939 |
| In-sample mean absolute error (AQI points) | 15.031288 |

Three actual rows selected before examining their predictions. The term-by-term manual sums matched R predict() to tolerance 1e-12; display terms rounded below, totals computed using full precision.

| Date | Prior AQI | Prior high F | Prior wind mph | Season | Intercept | AQI term | Temp term | Wind term | Season term | Predicted | Actual |
|---|---:|---:|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 2020-01-02 | 130 | 60.08 | 2.908017 | Winter | 17.470 | 86.345 | 11.150 | -5.193 | 3.501 | 113.27 | 102 |
| 2022-04-01 | 55 | 66.92 | 5.368647 | Spring | 17.470 | 36.531 | 12.420 | -9.586 | 0 | 56.83 | 61 |
| 2024-09-01 | 156 | 100.94 | 5.368647 | Fall | 17.470 | 103.615 | 18.734 | -9.586 | 6.329 | 136.56 | 140 |

Saved tables under output/tables: model_aqi_coefficients.csv, model_aqi_metrics.csv, model_aqi_predictions.csv, model_aqi_exclusions.csv, model_aqi_equation_check.csv. Diagnostic figures under output/figures: model_aqi_predicted_vs_actual.png/.pdf and model_aqi_residuals.png/.pdf. Both PDF renders visually checked; the predicted-versus-actual chart uses equal axes and a 45-degree reference. Residuals defined as actual minus predicted; dashed zero line. PNG and PDF versions generated in project style. Earlier protected hash inventory verified 98 data, script, and analytical output files unchanged.

Review facts (AI assistance, not student-authored interpretation): all expected coefficient signs match the initial numeric fit. The winter coefficient is small relative to its conventional uncertainty (nominal p=0.054); ordinary OLS standard errors are not adjusted for serial dependence or uneven error variance. The diagnostic residual spread appears wider at higher fitted AQI; some extreme days are substantially underpredicted (2020-09-13 actual 346 vs fitted 165.88). Residual range -131.06 to +181.66 AQI points. No formal additional diagnostic tests or refits performed. In-sample fit is not a demonstrated future forecasting performance; previous-day finalized data availability may differ from actual morning decision time. No causal claims. At the time of initial fitting, student review, interpretation and acceptance remained pending. The analyst later approved the numeric model with its documented limitations; see final interpretation below. Report placement of diagnostics remains pending.

## Analyst-approved final numerical interpretation (verbatim, 2026-12-22)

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

Prompt 8.2 complete. The analyst formally accepted the numerical AQI model with its documented limitations, approved saving these five interpretations verbatim, and authorized proceeding to Prompt 8.3. No changes to the accepted regression, its inputs, outputs or diagnostic figures.

## Prompt 8.3 - Initial linear probability model (2026-12-22)

The analyst authorized proceeding after the numerical model was accepted and its approved wording saved. Course Prompt 8.3 requires OLS on the binary target, unrestricted fitted probabilities, threshold 0.5, estimates, R-squared, range and out-of-range counts, two-by-two table and majority-class comparison, a probability-distribution figure by actual class, and verification that mean fitted probability equals observed yes share.

Target coding is already documented in documentation/codebook.md and documentation/codebook.csv: unhealthy = 1 if AQI > 100, else 0. Script recreates this target in memory and confirms exact equality with the existing 23-column processed data; no codebook or dataset change necessary. R script scripts/16_unhealthy_lpm.R uses ordinary least squares with the same four approved predictors and Spring reference. It verifies identical date-by-date sample and predictor values against the accepted numeric model's predictions table; 1,819/1,827 used, same 8 excluded. One excluded day was an unhealthy day, leaving 387 yes and 1,432 no. No imputation, split, alternative model, threshold tuning, rounding or capping of prediction values.

Fitted equation (coefficients rounded here only; full estimates saved):

Fitted probability = -0.450022002 + 0.006363349 * prior AQI + 0.002722321 * prior high (F) - 0.008643438 * prior wind (mph) + season adjustment (Spring 0; Winter -0.009417459; Summer +0.009384173; Fall +0.005788565).

| Metric | Result |
|---|---:|
| N used | 1,819 |
| Observed yes share | 387/1,819 = 21.275426% |
| Average raw fitted probability | 0.212754260582738 |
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

Verified mean fitted probability equals observed yes share to tolerance 1e-12 (same saved full-precision value), confusion counts sum to 1,819, and dates/exclusions match the numerical model. Percentages calculated from original unrounded values. Both diagnostic formats created and PDF visually rendered: output/figures/model_lpm_probabilities_by_actual.png and .pdf. Uses common bins and axes, within-actual-class percentages, raw fitted probability on horizontal axis, dashed 0.5 and dotted 0/1 boundaries. Figure bin counts saved for later report reproduction.

Saved tables in output/tables: model_lpm_coefficients.csv, model_lpm_metrics.csv, model_lpm_confusion.csv, model_lpm_predictions.csv, model_lpm_exclusions.csv, model_lpm_probability_bins.csv. Earlier protected hash inventory checked: 98 files unchanged. Numeric model script and outputs were only read, not rerun or modified.

AI review facts, not student-authored interpretation: numeric predictor signs agree with expectations. Summer and fall are slightly positive versus Spring, winter slightly negative; all three seasonal estimates have wide conventional uncertainty relative to their magnitudes (nominal p-values 0.726-0.804). Classical OLS standard errors are not adjusted for heteroskedasticity or temporal dependence. The cutoff misses 200 of 387 actual unhealthy days, despite higher overall accuracy than the majority baseline. Predictions below zero or above one cannot literally be valid probabilities; do not cap or delete them. Mean equality is an OLS identity, not proof of calibration or future accuracy. All results in-sample, with the already documented historical-data publication timing limitation. No changes in classification threshold. At initial fitting, analyst review and acceptance of the LPM were pending. See the subsequent approval and final analyst interpretation below.

## Analyst-approved final linear probability interpretation (verbatim, 2026-12-22)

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

**Separate analyst decision comment (verbatim):**

im tempted to keep this model but just documeant its limitations as its overall accuracy is useful, but missing more than half of actual unhealthy days and producing out-of-range probabilities make it unsuitable as a standalone advisory tool

Prompt 8.3 complete. The analyst explicitly approved retaining the fitted LPM for analysis with documented limitations, saving the five revised interpretations verbatim, and proceeding to Prompt 8.4. The model is not recommended as a standalone advisory tool. Keep the four approved predictors, original uncapped fitted probabilities and 0.5 classification cutoff; no refit or changes to data, estimates, evaluation or figures.

## Prompt 8.4 - Proposed cases (2026-12-22; analyst approval pending)

Course instructions require three cases selected for the decision-maker, both models' predictions in a single saved table, flags for predictor values outside the observed range, raw predictions without adjustments, and one worked arithmetic verification. Propose these hypothetical cases before inspecting any predictions:

| Case | Yesterday AQI | Yesterday high F | Yesterday wind mph | Target-day season |
|---|---:|---:|---:|---|
| Lower-concern morning | 50 | 70 | 7 | Spring |
| Potentially concerning hot day | 100 | 100 | 4 | Summer |
| Continued poor air quality | 150 | 95 | 3 | Fall |

Read-only R check of the accepted model sample (1,819): prior AQI 29-346; prior high 41-114.08 F; prior wind 0.4473873-18.3428776 mph; all four seasons present (Spring 456, Summer 460, Fall 455, Winter 448). Each proposed input is within both the overall and its respective season's marginal observed ranges. This does not establish that the exact combinations occurred; these are hypothetical input combinations. At this planning stage no predictions had been calculated. Subsequently all three cases were approved. See verified results below; neither accepted model was changed.

## Prompt 8.4 - Approved scenario predictions (2026-12-22)

Analyst explicitly approved all three proposed cases. scripts/17_model_cases.R reads the two accepted coefficient tables and existing predictions; it does not refit either model. It confirms that the saved coefficients reproduce both stored fitted-value series for all 1,819 modeling days (tolerance 1e-10), computes both predictions using the same design matrix for the three approved hypothetical inputs, and checks overall and corresponding seasonal marginal predictor ranges. All predictor range flags are None; this does not establish joint support or future accuracy.

| Case | Previous AQI | Previous high F | Previous wind mph | Target season | Predicted AQI | Raw fitted probability |
|---|---:|---:|---:|---|---:|---:|
| Lower-concern morning | 50 | 70 | 7 | Spring | 51.17 | -0.001796148 |
| Potentially concerning hot day | 100 | 100 | 4 | Summer | 103.88 | 0.433355429 |
| Continued poor air quality | 150 | 95 | 3 | Fall | 135.70 | 0.742959124 |

Case 2 arithmetic verification, using full precision in R and rounded terms here:

| Term | Numeric AQI | Linear probability |
|---|---:|---:|
| Intercept | 17.469602 | -0.450022002 |
| Previous AQI, 100 | 66.419597 | 0.636334937 |
| Previous high F, 100 | 18.559242 | 0.272232072 |
| Previous wind mph, 4 | -7.142459 | -0.034573751 |
| Summer adjustment | 8.573935 | 0.009384173 |
| Manual sum | 103.879917 | 0.433355429 |

Both independently substituted sums match the respective design-matrix estimates to tolerance 1e-12. Full precision saved in output/tables/model_case_predictions.csv, model_case_equation_check.csv and model_case_predictor_ranges.csv. Case 1 has an invalid negative raw fitted probability (-0.18% when displayed as a percentage); retained unchanged and flagged. Case 2 has numeric AQI above 100 but raw fitted probability below 0.5; these are different OLS models and outputs need not agree, and the disagreement matters for a hypothetical advisory decision. Case 3 has elevated estimates on both models. No definitive advisory decision follows from these hypothetical estimates; historical fit, publication timing, classification misses, invalid raw probability and possible joint extrapolation remain limitations. No change to either model, predictors, dataset, cutoff or prior results. All Prompt 8.4 calculation and verification requirements met. At the time of initial results, analyst review was pending; final interpretation and approval are recorded below.

## Analyst-approved final scenario interpretations (verbatim, 2026-12-22)

**1. Case 1 — Negative probability estimate**

The negative probability estimate of -0.18% shows one of the limitations of the linear probability model. Probabilities cannot actually be negative, so this prediction is not realistic or usable as an actual probability. It shows that even though the model can provide estimates, some of its predictions fall outside the valid probability range.

**2. Case 2 — Disagreement between the models**

The disagreement between the models is important because the numerical model predicts an AQI of 103.88, which is above the unhealthy threshold of 100. However, the linear probability model estimates a 43.34% chance of an unhealthy day, which is below the 50% cutoff. This means the models give different signals about the same conditions. As an air quality management official, I would be cautious about making an advisory decision based on either prediction alone.

**3. Case 3 — Higher concern**

Both models suggest that Case 3 has a higher risk of unhealthy air quality. The numerical model predicts an AQI of 135.70, while the linear probability model estimates a 74.30% chance of exceeding an AQI of 100. Since both results point toward worse air quality, this scenario gives a stronger warning than the other two. However, neither prediction guarantees what the actual AQI will be.

**4. Overall — Using the predictions for advisory decisions**

I would use both models as additional information when considering whether to issue a public air quality advisory, rather than relying entirely on either one. The predictions can help identify situations that deserve more attention, but the limitations of both models mean they should not replace actual air quality measurements or other available information. When the models disagree, like in Case 2, I would be especially cautious before making a decision.

Prompt 8.4 complete. Analyst approved saving the four scenario interpretations verbatim and proceeding to Prompt 8.5. No scenario values or calculations changed.

## Prompt 8.5 - Combined interpretation review (2026-12-22; quantitative statements pending)

Course instructions: check the student's sentences against both saved coefficient tables; list problems only rather than rewriting the student's interpretation, and quote the estimate each sentence depends on. Check slope units, percentages versus percentage points, holding other predictors fixed, association versus causation, and claims about future predictions.

Initial review of the approved numerical model, LPM and scenario interpretations: no remaining incorrect numerical claims, sign claims, causal claims or future-performance overstatements found. The student correctly distinguished the targets, conditional directions, seasonal uncertainty, in-sample metrics, invalid probability estimates and advisory limitations. However, the student's coefficient statements primarily describe direction, not quantitative changes in the outcome per predictor unit. To verify slope units and probability-versus-percentage-point interpretation explicitly, request concise student-written comparative statements for yesterday AQI, prior high, prior wind and summer versus Spring using the saved coefficients below. Do not draft the student's interpretation or mark Prompt 8.5 complete until reviewed.

| Predictor | Numeric AQI coefficient | LPM coefficient (raw probability units) |
|---|---:|---:|
| Yesterday AQI | +0.66419597349475 | +0.00636334937135737 |
| Yesterday high F | +0.185592415044892 | +0.00272232071567758 |
| Yesterday wind mph | -1.78561482793668 | -0.00864343779920155 |
| Summer versus Spring | +8.57393498164416 | +0.00938417304411406 |

Source: output/tables/model_aqi_coefficients.csv and output/tables/model_lpm_coefficients.csv. No refit or new analysis. The analyst subsequently provided the quantitative statements below.

## Analyst-approved final quantitative comparisons (verbatim, 2026-12-22)

1. Yesterday's AQI increases by 10 points

Holding the other predictors constant, the numerical model predicts today's AQI will increase by about 6.64 points. The linear probability model estimates that the chance of an unhealthy day increases by about 6.36 percentage points.

2. Yesterday's high temperature increases by 10°F

The numerical model predicts today's AQI will increase by about 1.86 points. The linear probability model estimates that the chance of an unhealthy day increases by about 2.72 percentage points.

3. Yesterday's wind speed increases by 5 mph

The numerical model predicts today's AQI will decrease by about 8.93 points. The linear probability model estimates that the chance of an unhealthy day decreases by about 4.32 percentage points.

4. Summer compared with spring

Holding the other predictors constant, the numerical model predicts an AQI about 8.57 points higher in summer than in spring. The linear probability model estimates that the chance of an unhealthy day is about 0.94 percentage points higher in summer.

**Scope of comparisons (explicitly approved clarification):** all four comparisons, including temperature and wind, hold all other approved predictors constant. All eight magnitudes, units, signs, and percentage-point conversions verified against the full-precision coefficients recorded above. The small summer LPM estimate remains statistically uncertain as documented earlier. Association only; no causal or future-performance claim.

Prompt 8.5 and Part 8 complete. The analyst explicitly approved saving these student-written comparisons and the scope clarification, and closing the modeling checkpoint. Both models, scenarios, estimates, and existing output files unchanged. The next required course checkpoint is Prompt 9.1, Master script and README; no replication-package implementation or clean-session run initiated yet.
