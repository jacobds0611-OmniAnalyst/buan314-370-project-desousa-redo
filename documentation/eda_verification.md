# EDA independent spreadsheet verification

Date: 2026-12-20
Analyst: Jacob de Sousa

The analyst downloaded a separate byte-identical copy of the analytical CSV, opened it in Excel, and reported the independently computed results in a screenshot. The student-saved workbook was copied byte-for-byte from Downloads and contains the six specified Excel formulas in AB1:AB6. The screenshot displays the calculated results. The saved workbook XML contains the formulas but no cached result values; the displayed Excel values below were transcribed from the screenshot.

| Check | Excel formula | Excel (student screenshot) | R result (rounded identically) | Match |
|---|---|---:|---:|---|
| Fall days | COUNTIF(M2:M1828,"Fall") | 455 | 455 | Yes |
| Fall mean AQI | AVERAGEIF(M2:M1828,"Fall",B2:B1828) | 91.8 | 91.8 | Yes |
| Unhealthy fall days | COUNTIFS(M2:M1828,"Fall",P2:P1828,1) | 147 | 147 | Yes |
| Rainy days | COUNTIF(Q2:Q1828,1) | 195 | 195 | Yes |
| Rainy mean AQI | AVERAGEIF(Q2:Q1828,1,B2:B1828) | 47.6 | 47.6 | Yes |
| Unhealthy rainy days | COUNTIFS(Q2:Q1828,1,P2:P1828,1) | 2 | 2 | Yes |

R sources: output/tables/eda_03_season.csv; output/tables/eda_08_rain.csv. The original analytical CSV remains unchanged.

Workbook evidence (local project copy): documentation/EDA_verification.xlsx
SHA-256: 4831A9103244EE48A5D04B64C05DB23E571480E564B4B2A6D32FBBC9312C736F

Result: All six values agree, with mean AQI compared at the displayed one-decimal precision. Verification checked these two EDA group summaries, not every EDA calculation.
