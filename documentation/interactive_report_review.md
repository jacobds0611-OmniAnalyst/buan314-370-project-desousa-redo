# Interactive report build and local verification — 2026-12-24

Scope: approved combined Prompts 11.3–11.5. The original static figures, analytical tables, processed data and R models were not changed. The single-file page uses native SVG, HTML tables, CSS and JavaScript; the exported JSON exactly matches its embedded block. No GitHub publication.

## Figure-by-figure reading checklist (Prompt 11.3)

Use these existing R prototypes and corresponding page anchors in `docs/index.html`. The values below come from the saved analytical tables or the earlier R export validation, not from the displayed page. The page defaults have the original data and comparison forms; responsive layouts may rearrange panels. Open the prototype and the HTML view side by side for the remaining full visual comparison.

| Figure | Prototype PNG in output/figures | HTML anchor | Three independent reference values |
|---|---|---|---|
| 1 | eda_01_aqi_distribution.png | #figure-1 | N=1,827; mean 78.01 AQI; 388 above 100 |
| 2 | eda_02_weather_by_season.png | #figure-2 | Summer high: N=460; median 100.04 F; Q1 95 F |
| 3 | eda_03_seasonal_outcomes.png | #figure-3 | Fall mean 91.8; summer 153/460 unhealthy (33.3%); spring 22/460 (4.8%) |
| 4 | eda_04_month_and_year.png | #figure-4 | September pooled mean 103.0; 2020 rate 27.0%; 2024 rate 21.6% |
| 5 | eda_05_pollutant_by_season.png | #figure-5 | Summer ozone 391/460; winter PM2.5 407/452; 388 unhealthy days overall |
| 6 | eda_06_temperature_and_aqi.png | #figure-6 | High r=0.405; low r=0.340; N=1,827 per panel |
| 7 | eda_07_wind_and_aqi.png | #figure-7 | Calm 199/771 (25.8%); light 188/891 (21.1%); breezy 1/158 (0.6%) |
| 8 | eda_08_rain_and_aqi.png | #figure-8 | Dry mean 81.6; rain mean 47.6; rainy unhealthy 2/195 |
| 9 | eda_09_humidity_by_season.png | #figure-9 | Spring r=-0.545; fall r=-0.365; summer paired N=457 |
| 10 | eda_10_previous_aqi.png | #figure-10 | Prior <=100: 133/1,438 (9.2%); prior >100: 254/388 (65.5%); 2020-09-13 prior 198/current 346 |
| 11 | eda_11_heat_wind_season.png | #figure-11 | Fall hot-calm mean 130.8; 65/84 (77.4%); hot-light mean 104.7 |
| 12 | eda_12_extreme_and_missing.png | #figure-12 | 11 extreme; 11 missing-weather days; sensitivity mean 76.94 (N=1,816) |
| Correlation | correlation_heatmap_report.png | #figure-correlation | Prior/current AQI r=0.785; both temperatures r=0.935; prior high/relative humidity r=-0.871 |
| Numerical diagnostic | model_aqi_predicted_vs_actual.png | #figure-model-aqi | N=1,819; actual maximum 346; fitted maximum 265.11 |
| Probability diagnostic | model_lpm_probabilities_by_actual.png | #figure-model-lpm | 1,432 actual non-unhealthy; 387 actual unhealthy; cutoff 0.5 |
| Residual diagnostic | model_aqi_residuals.png | #figure-model-residual | N=1,819; minimum residual -131.06; maximum 181.66 AQI points |

Read-only comparison of exported cells against saved CSVs: Q1 totals and categories 29; Q3 20; Q4 445; Q5 72; Q6 50; Q7 15; Q8 10; Q9 25; Q10 transitions 10; Q11 140; Q12 10; numerical prediction points 5,457; LPM bins 276; numerical metrics 14; LPM metrics 25; correlation 324 and pair counts 324. No discrepancies among these checks. Earlier script 18 validates boxplot N and medians, all histogram counts/threshold total and quality markers. All 17 visualization slots constructed in an isolated JavaScript DOM-structure test; 293 boxplot outlier marks, 3,654 temperature scatter points, 1,823 humidity points, 1,826 persistence points plus focus marker, 1,819 points each in numerical diagnostics. No sampling. Actual Chrome observations include Figures 4, 5 (partial view), 10, 11 and explorer; full visual side-by-side and every-figure mobile verification remain outstanding. 

## Explorer (Prompt 11.4)

Read-only R independently filtered the processed CSV; compare these expected values with the page. No saved analytical result was changed.

| Season | Inclusive high range (F) | Days | Mean AQI | Unhealthy days | Share |
|---|---|---:|---:|---:|---:|
| All | 40–115 | 1,827 | 78.01 | 388 | 21.2% |
| Fall | 40–115 | 455 | 91.79 | 147 | 32.3% |
| All | 90–115 | 587 | 100.91 | 262 | 44.6% |
| Fall | 90–115 | 133 | 121.18 | 89 | 66.9% |
| Winter | 100–115 | 0 | — | 0 | — |
| Spring | 100–105 | 4 | 112.75 | 4 | 100.0% |

Chrome visibly verified baseline, season-only, range-only, combined filters, updated histogram and reset, using keyboard and pointer. DOM-structure test also verified empty and small-group messages and summaries against the R results (initial test expected hyphens rather than em-dashes; corrected test expectation only; passed). Student independent confirmation not yet recorded. 

## Read-only audit status (Prompt 11.5)

- **Counterparts:** 16/16 slots populated by native rendering; explorer is additional. No exported image used. Figure-by-figure visual parity not yet fully demonstrated side by side.
- **Numbers:** No discrepancies in the checked saved data/embedded tables and displayed sampled outputs; full exhaustive page-text comparison and visual parity review are still pending. Do not claim all numbers have been independently audited.
- **Single-file:** 625,188 bytes; embedded JSON matches saved export. Chrome Network panel on reload reported local index.html and an internal data:image/svg+xml resource only; zero external requests. External reference hyperlinks are optional navigation, not required resources.
- **Offline copy:** scratch/interactive_offline_test_20261224_170752/index.html alone, SHA-256 51451DCC9FD1D61C209E43CA63E0ED7D2CB7185FBD63E979CFDF9B1FCE50A493 identical to source; Chrome DevTools Offline reload succeeded and explorer rendered correct values. Restored browser network settings.
- **Phone:** 400px responsive Chrome viewport rendered explorer, summary cards and scrollable histogram. Some panels intentionally scroll horizontally to preserve readable labels. Full check of all individual figures/controls at phone width is pending.
- **Interactions:** Chrome selected 2020 and 2024 in Figure 4; totals 366/99 (27.0%) and 366/79 (21.6%), monthly plots and annual highlight changed. DOM test also verified 2023. Figure 10 selected the extreme point (2020-09-13, prior 198/today 346); date lookup tested in DOM-structure test. Figure 11 selected Fall: 455 days, 147 unhealthy (32.3%), hot calm 130.8 and 65/84, zero hot-breezy shown as "No days". DOM test verified other seasons. Full duplicate-point and phone touch tests pending.
- **Warnings:** R reported known C.UTF-8 startup locale warnings. Chrome console showed no page error messages; toolbar showed four warning indicators whose specific provenance was not established. Full verification of warning origin remains pending.

Implementation complete locally; full audit not yet closed. Do not publish until remaining checks and approval. Full 18-step isolated master reproduction remains pending; prior 17-step fresh-copy test is separately documented. Static report PDF link (and report date/recording link in static report) remain pending.

## Final audit addendum — 2026-12-24 (read-only review of report and results)

- Reviewed all 16 figure counterparts with their original R PNGs in a side-by-side browser harness at desktop and a 400px responsive preview (scratch/interactive_audit_20261224/compare.html). All figure sections rendered, with intended stacked and horizontally scrollable narrow panels; this was a section-level visual comparison, not a pixel-by-pixel comparison of every panel. Dragged a narrow chart horizontally to reach the rain bar.
- On narrow views tested Figure 4 year 2024 (366 days, 79 unhealthy, 21.6%), Figure 10 extreme point date 2020-09-13 (prior AQI 198, current 346) and Figure 11 Fall (455 days, 147 unhealthy, 32.3%). In the actual mobile-emulation explorer, Fall and 90–115 F yielded 133 days, mean 121.18, 89 unhealthy, 66.9%; reset restored 1,827 days, mean 78.01, 388 unhealthy, 21.2%. Separate duplicate-point/touch-device exhaustive testing was not performed.
- Compared the page prose to the audited static source, normalizing presentation markup: 59 of 87 paragraph elements matched directly, including all approved student narrative; remaining elements were labels, metadata, links, instructions and model/scope setup. Reviewed numeric labels and setup against the existing sources. Additional comparisons covered 14,616 daily field cells and 1,827 flags, 69 codebook fields, 56 model coefficient cells, 8 confusion cells, 24 scenario cells and 10 lag correlation cells. No numerical discrepancies found in these checks. These supplement the prior export/table checks above.
- **Presentation finding requiring correction before publication:** the CSS rule for reference lines overrides explicit orange threshold strokes in Figures 6, 9, 10 and 12, rendering them dark navy. The neutral vertical threshold in Figure 10 is also overridden. Data marks and values were not affected. Recommend a targeted reference-line color correction preserving diagonal/neutral styles and existing analytical figures. No change made during read-only audit. Other responsive layout/tick differences are presentation-only. Browser reported no visible page errors; four warning indicators were not attributable to a specific message.
- The standalone offline proof remains valid for the identical HTML. The 18-step isolated local reproduction succeeded; see replication_18_step_review.md and replication_18_step_comparison.csv. No original analytics or HTML modified during this audit.
- Audit performed; Prompt 11.5 closure/publication awaits correction and review. Student independent verification and independent classmate reproduction are not yet documented. Static report PDF link and recording link remain pending.

## Approved reference-line correction — 2026-12-24

Removed the unconditional CSS stroke override; explicit threshold colors now apply, neutral scatter vertical line is specified and the diagonal is explicitly navy. Verified the revised HTML matches the isolated 18-step HTML except for these two style replacements, with identical embedded data. Chrome visibly confirmed orange AQI 100 horizontal and neutral vertical lines in Figure 10; Figures 6, 9 and 12 use the same corrected styling. Other content and results unchanged. Corrected page SHA-256: C18D84408210C90A44BB911D4557E667EAC62D5C939C62A3D95597DFFA5E8352. Local audit correction complete; public testing and independent student checks outstanding.

## Public GitHub Pages verification - 2026-12-24

GitHub Pages deployment from main /docs succeeded: workflow run 51704699504, build #1. Live URL: https://jacobds0611-omnianalyst.github.io/buan314-370-project-desousa-redo/ . Verified 18 internal anchor targets and three external destinations (EPA, NOAA and repository). Fingerprints of three inline scripts and two styles matched the local corrected page; browser DOM comparison did not establish byte-for-byte raw file identity. Baseline explorer displayed 1,827, 78.01, 388 and 21.2%; fall and 90-115 F displayed 133, 121.18, 89 and 66.9%; reset restored baseline. Independent student and classmate tests remain outstanding. Added the final static PDF link after Overleaf compilation; public link verification awaits the next push/deployment.
