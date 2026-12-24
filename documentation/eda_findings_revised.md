# EDA Findings and Interpretation

### 1. AQI distribution

I found that most days had moderate air quality, with an average AQI of 78. About 57.8% of days (1,056 out of 1,827) were moderate, while 21.2% (388 out of 1,827) exceeded an AQI of 100. This supported my expectations because I expected most days to have moderate air quality, with a smaller but still concerning percentage of unhealthy days. The results showed that unhealthy air quality was an important issue, even though most days did not exceed an AQI of 100.

### 2. Weather patterns

I found that temperatures were much higher during the summer, averaging 98.8°F across 460 days, compared to 60.3°F during the winter across 452 days. Average wind speed was also higher in summer at 7.64 mph across 460 days, compared to 4.23 mph across 449 winter days. Humidity showed the opposite pattern, averaging 35% across 457 summer days and 73% across 452 winter days. This supported my expectations about seasonal weather differences and showed how much weather conditions change throughout the year.

### 3. Seasonal air quality

I found that summer and fall had the worst air quality overall, while spring had the best. Fall had the highest average AQI at 91.8 across 455 days, while summer had the highest percentage of unhealthy days at 33.3% (153 out of 460 days). Spring had an average AQI of 55.7 and only 4.8% unhealthy days (22 out of 460). This supported my expectations that summer and fall would have the worst air quality and spring would have the best. Interestingly, when the 11 extreme AQI days were temporarily removed, summer overtook fall in average AQI, suggesting that a small number of extreme days influenced fall's overall average.

### 4. Monthly and yearly trends

I found that September was the worst month for air quality, with an average AQI of 103 and 43.3% unhealthy days (65 out of 150). March had the best results, with an average AQI of 48.4 and zero unhealthy days across 155 observations. This supported my expectation that summer and early fall would have worse air quality, although September actually had the worst results. The yearly results showed that the percentage of unhealthy days declined each year from 2020 through 2023, falling from 27.0% in 2020 (99 out of 366 days) to 22.5% in 2021 (82 out of 365), 19.2% in 2022 (70 out of 365), and 15.9% in 2023 (58 out of 365). However, the percentage increased again to 21.6% in 2024 (79 out of 366). This showed that air quality improved over the first four years before getting worse again in 2024. The yearly pattern was an additional finding rather than something I had specifically predicted.

### 5. Dominant pollutants

I found that ozone was the main pollutant during the summer, accounting for 85% of summer days (391 out of 460). During winter, PM2.5 was the main pollutant on 90% of days (407 out of 452). Looking specifically at unhealthy days, ozone was the defining pollutant on 229 out of 388 days, or 59.0%. This showed that the type of pollution affecting air quality changes depending on the season and that ozone played a major role in unhealthy air quality across the dataset. My expectations about wildfire smoke, factories, and farming were partly related to this, but the data identifies the pollutants rather than where they come from.

### 6. Temperature

I found a positive relationship between daily high temperatures and AQI, with a correlation of 0.405 across 1,827 observations. Daily low temperatures also had a positive relationship with AQI, with a correlation of 0.340 across 1,827 observations. This means that warmer days generally tended to have worse air quality. This supported my original expectation, although temperature alone does not explain all the changes in AQI.

### 7. Wind speed

I found that calm days had an average AQI of 87.3 across 771 days, with 25.8% being unhealthy (199 out of 771). Light-wind days averaged 75.3 AQI across 891 days, with 21.1% unhealthy (188 out of 891). Breezy days had a much lower average AQI of 48.8 across 158 days, with only 0.6% being unhealthy (1 out of 158). This supported my expectation that wind speed would be related to air quality. Days with stronger winds generally had better air quality, while calm days had worse results. Wind may help disperse pollution, but this analysis shows an association rather than proving that wind directly caused the difference.

### 8. Precipitation

I found that dry days had an average AQI of 81.6 across 1,632 days, compared to 47.6 across 195 rainy days. Only 2 out of 195 rainy days were considered unhealthy, compared to 386 out of 1,632 dry days. This strongly supported my expectation that rainy days would generally have better air quality. Rain may help remove particles from the air, but these results show an association between rainy conditions and lower AQI rather than proving that rain directly caused the improvement.

### 9. Humidity

I found a negative relationship between humidity and AQI overall, with a correlation of -0.274 across 1,823 observations. The relationship was strongest during spring (-0.545), followed by fall (-0.365), summer (-0.251), and winter (-0.058). This partly supported my expectations because I expected humidity to have some relationship with air quality, although I wasn't sure which direction it would go. The results showed that the relationship was much stronger during certain seasons than others.

### 10. Previous-day AQI

I found a strong positive relationship between yesterday's AQI and today's AQI, with an overall correlation of 0.785 across 1,826 observations. Fall had the strongest seasonal relationship at 0.778, followed by winter at 0.723, summer at 0.716, and spring at 0.677. I also found that after an unhealthy day, the following day was unhealthy 65.5% of the time (254 out of 388). In comparison, after a day with an AQI of 100 or lower, the following day was unhealthy only 9.2% of the time (133 out of 1,438). This supported my expectation that air quality problems can continue across multiple days. It also showed that yesterday's AQI could be a useful indicator of today's air quality.

### 11. Combined weather conditions

I found that hot and calm days during the fall had particularly poor air quality. Across 84 days, the average AQI was 130.8, and 77.4% of those days (65 out of 84) exceeded an AQI of 100. For comparison, hot but not calm days averaged 104.7 AQI across 49 days, with 49.0% unhealthy, while calm but cooler days averaged 90.7 AQI across 211 days, with 25.1% unhealthy. The hot but not calm group includes days with wind speeds of at least 5 mph, so it does not necessarily mean those days were breezy. I also found that hot and calm summer days had an average AQI of 125.8, with 70.0% unhealthy (14 out of 20 days). However, this summer group had a relatively small sample size, so those results should be interpreted with caution. Overall, these findings supported my expectation that high temperatures combined with low wind speeds would be associated with worse air quality.

### 12. Missing and unusual values

I found that seven wind measurements and four humidity measurements were missing from the dataset. I also identified 11 days with AQI values above 200, with nine of those extreme days occurring in 2020. When I temporarily excluded the 11 extreme AQI days, the average AQI decreased from 78.01 to 76.94, while the percentage of unhealthy days decreased from 21.24% to 20.76%. This showed that extreme values influenced some of the overall results, but the changes were relatively small. The overall seasonal patterns remained similar, although summer overtook fall in average AQI after removing the extreme days.
