# Part 12 - presentation storyboard and cue cards (draft for Jacob's review)

20 minutes (1,200 seconds). Existing approved PDF figures only; no new analysis. This is a delivery plan, not a speech script. The live demonstration requires the verified public interactive URL. The final postmortem slide requires Jacob's own completed reflection.

| Slide / finding title | Seconds | Existing visual | Up to three short slide lines | Three short speaking cues |
|---|---:|---|---|---|
| 1. Fresno County needs earlier signals of unhealthy air | 120 | eda_01_aqi_distribution.pdf | 388 of 1,827 days; 21.2% above 100; Public advisory planning | Advisory planning; 388 of 1,827; Two outcomes |
| 2. Two analyses support advisory planning | 120 | None | Describe daily AQI and unhealthy share; Predict AQI and threshold status; Prescriptive problem: future work | Descriptive patterns; Predictive risk; Future resource decisions |
| 3. Five years of daily data support the analysis | 120 | None | EPA AirData; NOAA airport station; 1,827 days, 23 variables | Fresno County scope; Five historical years; One airport station |
| 4. Cleaning retained every calendar day | 120 | None | Date-based merge; Missing weather retained; 1,819 model observations | Date-based merge; Missing values retained; Same model sample |
| 5. Fall mean AQI was highest; summer had the highest unhealthy share | 60 | eda_03_seasonal_outcomes.pdf | Fall average 91.8; Summer 33.3%; Spring best | Fall average 91.8; Summer 33.3%; Seasonal monitoring |
| 6. September was the riskiest month | 60 | eda_04_month_and_year.pdf | September 65 of 150 unhealthy; 43.3%; Annual trend not uniform | September peak; 65 of 150; Annual differences |
| 7. Defining pollutants differed by season | 60 | eda_05_pollutant_by_season.pdf | Summer ozone 85%; Winter PM2.5 about 90%; Sources not established | Summer ozone; Winter PM2.5; Pollutants not sources |
| 8. Previous-day AQI was strongly related to today's AQI | 60 | eda_10_previous_aqi.pdf | Correlation 0.785; 65.5% vs 9.2%; Persistence | Previous-day AQI; 65.5 versus 9.2; Persistence matters |
| 9. Hot and calm fall days had worse air quality | 60 | eda_11_heat_wind_season.pdf | 65 of 84 unhealthy; 77.4%; Alternatives partly explain pattern | Hot calm fall; 65 of 84; Association not causation |
| 10. Numerical regression explains substantial historical AQI variation | 60 | model_aqi_predicted_vs_actual.pdf | Historical R-squared 63.98%; RMSE 21.24; Extreme days underestimated | Four lagged predictors; RMSE 21.24; Historical fit only |
| 11. High accuracy masks missed unhealthy days | 60 | model_lpm_probabilities_by_actual.pdf | 86.15% historical accuracy; 200 of 387 missed; 386 out of range | Historical accuracy; 200 unhealthy missed; Invalid probabilities |
| 12. Interactive filters reveal selected groups | 120 | Live interactive report | Select season; Change temperature range; Read updated chart and summaries | Full dataset baseline; Change both controls; Compare selected group |
| 13. Use models as additional planning tools | 100 | None | Watch summer/fall and after unhealthy days; Confirm with actual measurements; Test future days and logistic regression | Advisory planning; Future validation; Better local data |
| 14. AI collaboration postmortem | 80 | None | [Jacob's strong area]; [Jacob's weak area]; [Jacob's future change] | [Student cue]; [Student cue]; [Student cue] |

All PDF visuals are located in output/figures/. Total: 20 minutes. Eight existing report visuals are planned. The postmortem and cue placeholders must be completed by Jacob using the actual prompt-log evidence. Draft PDF prepared (BUAN314_slides_draft.pdf, 14 slides, eight unmodified vector source figures). Only the student-authored postmortem slide remains unfinished; recording is pending.

Timing adjustments: if running long, shorten the September/monthly discussion first (retain the figure). If running short, spend more time demonstrating the explorer or explaining missed unhealthy days. On model slides explain the same four approved predictors (yesterday AQI, high temperature, wind speed, and known season) and qualify historical accuracy. Case 3 uses prior AQI 150, high temperature 95 F, wind 3 mph, Fall; predicted AQI 135.70 and 74.30% risk.

## Slideshow-only delivery update - 2026-12-24

Jacob reported that Professor Levkoff canceled the recording; no recording is prepared. The finished slideshow-only PDF is `BUAN314_slides.pdf`, with the first 13 slides unchanged and slide 14 using factual points from the approved AI-use statement instead of blank personal-reflection prompts. It does not represent a completed student postmortem. The original timing/cue plan above is retained as historical planning evidence; the personal written postmortem remains a separate outstanding requirement.

## Final postmortem slide revision - December 24, 2026

Slide 14 now summarizes Jacob’s completed student-authored reflection: strongest partnership in R scripts and regression (entries 65–78); workflow inefficiency (111 and 121); earlier organization, clearer boundaries and independent checks (11, 39, 65 and 121). The first thirteen slides and existing charts were preserved. The prior slide and storyboard notes above document the historical delivery. See [postmortem](../documentation/postmortem.md).
