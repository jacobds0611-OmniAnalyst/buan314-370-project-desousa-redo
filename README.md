# Fresno County Air Quality: A Descriptive and Predictive Analysis
Jacob de Sousa | BUAN 314-370

Project status: descriptive analysis and two predictive models complete; Prompts 8.1-8.5 closed. Prompt 9.1 is closed: the master script, local isolated reproduction test and analyst-approved working README are complete. Prompt 9.2 (software versions) is complete; Prompt 9.3 (formal fresh GitHub copy test) passed on 2026-12-23; independent classmate reproduction remains outstanding. Part 9 is not formally closed. One observation per Fresno County calendar day, 2020-2024 (1,827 days, 23 analytical variables). Decision-maker: Fresno County air quality management official.

## Repository and deliverables

Repository: https://github.com/jacobds0611-OmniAnalyst/buan314-370-project-desousa-redo

- [Proposal](documentation/proposal.md).
- [Static report PDF](report/Fresno_County_Air_Quality_Report.pdf): compiled in Overleaf, December 24, 2026; 14 main pages including title, 1 reference page, 8 supplementary pages and 6 lettered appendix pages (29 total). [LaTeX source](report/static/).
- Interactive report: [standalone HTML](docs/index.html); built and audited locally. [GitHub Pages report](https://jacobds0611-omnianalyst.github.io/buan314-370-project-desousa-redo/) (published and assistant-tested on December 24, 2026; independent student verification remains outstanding).
- [Presentation slides (PDF)](presentation/BUAN314_slides.pdf): 14 slides, eight existing analytical visuals. Jacob reported on December 24 that Professor Levkof canceled the recording requirement; no recording URL is supplied. The separate student postmortem is linked below.
- [Postmortem](documentation/postmortem.md): student-authored task ratings and six reflections saved after evidence review; [evidence tally](documentation/postmortem_evidence.md). Independent verification of three evidence counts is not confirmed; the student chose to retain substantive wording after review.

## Three problem statements

Final student-authored statements, reviewed under Prompt 1.4 and approved for verbatim saving. The [proposal](documentation/proposal.md) contains the five-part verification table and variable lists.

- Descriptive: An air quality management official needs to understand how daily AQI (AQI points) and the percentage of days with AQI above 100 in Fresno County from 2020–2024 varied by season, weather, and defining pollutant to identify patterns in unhealthy air quality and help plan public advisories.
- Predictive: An air quality management official needs to estimate daily AQI (AQI points) and whether AQI will exceed 100 in Fresno County during 2020–2024, using yesterday's AQI, yesterday's high temperature, yesterday's wind speed, and today's known season at the beginning of each target day to help anticipate when public advisories may be needed. Predictions depend on previous-day measurements being available, which may be delayed or revised.
- Prescriptive: An air quality management official in Fresno County needs to use findings from the 2020–2024 historical analysis to decide which days to issue public air quality advisories to minimize the number of days with AQI above 100 that do not receive an advisory, while working within limited staffing and communication resources. Determining specific resource limits would require additional data, and no optimization will be performed in this project.

## Data sources and availability

- U.S. Environmental Protection Agency (EPA), Air Quality System (AQS) AirData, [Daily AQI by County](https://aqs.epa.gov/aqsweb/airdata/download_files.html), annual nationwide extracts 2020-2024, filtered to Fresno County (state 06/county 019). Raw archives: `data/raw/daily_aqi_by_county_2020.zip` through `daily_aqi_by_county_2024.zip`. [File formats](https://aqs.epa.gov/aqsweb/airdata/FileFormats.html); [county AQI definition](https://aqs.epa.gov/aqsweb/documents/aqi/aqi_data.html). Original retrieval date: UNVERIFIED.
- NOAA National Centers for Environmental Information (NCEI), GHCN-Daily, Fresno Yosemite International station USW00093193: [station metadata](https://www.ncei.noaa.gov/cdo-web/datasets/GHCND/stations/GHCND:USW00093193/detail), [station CSV](https://www.ncei.noaa.gov/data/global-historical-climatology-network-daily/access/USW00093193.csv) and [dictionary](https://www.ncei.noaa.gov/pub/data/ghcn/daily/readme.txt). Raw station file: `data/raw/USW00093193.csv`. Publisher-preferred dataset citation: Menne et al. (2012), GHCN-Daily, Version 3, NOAA National Climatic Data Center, USW00093193 station subset ([doi:10.7289/V5D21VHZ](https://doi.org/10.7289/V5D21VHZ)); also cite the methods article by Menne et al. (2012) ([doi:10.1175/JTECH-D-11-00103.1](https://doi.org/10.1175/JTECH-D-11-00103.1)). Full citations are in [provenance](documentation/data_provenance.md). Documentation version 3.35 was viewed on 2026-12-17; original data retrieval date and exact daily data build: UNVERIFIED.
- Acquisition and reproduction: R download attempts on 2026-12-17 encountered SSL errors. The six student-supplied archived inputs from the original project matched the supplied manifest's MD5 checksums and dimensions; the source dictionaries were manually downloaded by Jacob on 2026-12-17. Use the verified archived copies in `data/raw/`. `data/raw/download_manifest.csv` contains exact URLs, dimensions and MD5 checksums, not original retrieval timestamps. The download script verifies existing analytical inputs without overwriting them; when absent, it attempts downloads in the isolated copy and stops on a download, checksum or dimension failure. Missing dictionaries can require manual retrieval; their recorded hashes are separate from the six analytical inputs. Publisher records may change, so fresh downloads may not reproduce the original bytes. The successful local reproduction used archived inputs, not fresh downloads.
- Data licensing: EPA's [AirData permission FAQ](https://www.epa.gov/outdoor-air-quality-data/do-i-need-request-permission-use-monitoring-data-and-graphics-airdata) identifies AQS ambient monitoring data as public domain, supporting academic use and redistribution of the five county AQI archives. NOAA's [GHCN-Daily documentation](https://www.ncei.noaa.gov/pub/data/cdo/documentation/GHCND_documentation.pdf) identifies restrictions for non-US location data; our verified USW00093193 CSV covers a US station, and no restriction on redistribution of this station CSV for academic replication was identified in the reviewed documentation. Use the publisher-preferred citations documented in [provenance](documentation/data_provenance.md), including the [NOAA dataset metadata](https://www.ncei.noaa.gov/metadata/geoportal/rest/metadata/item/gov.noaa.ncdc:C00861/html). No blanket license claim is made for other EPA or NOAA materials. Archived EPA FileFormats.html contains third-party GPL JavaScript notices, which must be preserved; the two third-party components are addressed by [GPL v2 license text](data/raw/COPYING-GPL-2.0.txt) and [source-specific notice](data/raw/FileFormats-LICENSE-NOTICE.txt). The project as a whole is not represented as GPL-licensed. Original retrieval dates and exact NOAA daily data build remain unverified.
- Raw data and source dictionary originals remain unchanged. [Original data manifest](data/raw/download_manifest.csv), [verified manifest](documentation/raw_manifest.csv), [dictionary manifest](documentation/dictionary_manifest.csv).
- County maximum AQI is not individual exposure, and one weather station is not county-wide. The predictive models are historical in-sample fits using prior-day observed AQI/weather and target-day season, not verified real-time forecasts; availability of finalized previous-day measurements at the decision time has not been verified.

## Software

Tested locally on Windows using R 4.6.2 (2026-10-29 ucrt), locale C. Standard R packages only: base, utils, tools, stats, graphics, grDevices (all 4.6.2 in the tested installation). No CRAN package installation is needed for the 18 numbered scripts. RStudio is optional as an interface; the isolated test used Rscript, not RStudio. The [software version record](documentation/software_versions.txt) documents the verified versions, restoration instructions and dependency audit; no required package is missing. Graphics output may depend on OS fonts and graphics devices; PDF metadata timestamps can vary even when rendered figures are identical.

## Reproduce the analysis (five steps)

1. Obtain the repository and open its root folder (the folder containing this README, run_all.R and scripts/) in RStudio or a terminal. Obtain a fresh copy from the existing [redo repository](https://github.com/jacobds0611-OmniAnalyst/buan314-370-project-desousa-redo) on the main branch. The formal fresh-copy test passed using published commit `2562aff51230822fa4b051f7765db1c7d8f73c74`.
2. Verify that `data/raw/` contains `download_manifest.csv`, the six verified analytical inputs (five EPA archives and one NOAA station CSV) and the two source dictionaries `FileFormats.html` and `readme.txt`. Prefer the exact archived copies; if any source is missing, follow the acquisition instructions above. Do not substitute revised data. A fresh network download is not guaranteed to succeed or match.
3. Start a clean R session in the repository root. In a terminal with Rscript on PATH, run `Rscript --vanilla run_all.R` (tested using the installed Rscript.exe on Windows). If Rscript is not on PATH, use its full installation path. Alternatively, in a freshly restarted RStudio session with the working directory set to the repository root, run `source("run_all.R")` (this alternative has not been independently tested). The runner invokes a separate `Rscript --vanilla` process for each numbered script.
4. Read the displayed isolated directory `scratch/replication_...`. The runner copies raw inputs, the root README, numbered scripts and hand-authored docs/index.html into this new directory, creates empty output and documentation folders, and runs scripts 01 through 18 in order. It stops and prints the relevant log on any nonzero exit; it never overwrites accepted project files. No previous processed data or analytical outputs are copied. The runner reproduces the existing analysis and rebuilds the interactive report data block; the Overleaf PDF, slides and recording are separate manually assembled deliverables.
5. Open that run's `data/processed/`, `output/tables/`, `output/figures/` and `documentation/` for regenerated files. `run_logs/step_status.csv`, `run_logs/generated_files.csv`, `run_logs/run_info.txt` and the individual script logs record timings, file hashes and warnings. For the first local clean test, elapsed time was 35.85 seconds (allow roughly one minute with archived files on a comparable system; download time is separate). See the [replication review](documentation/replication_9_1_review.md) and [file-by-file comparison](documentation/replication_9_1_comparison.csv). Do not copy regenerated files over accepted files without review.

## Folder map

| Path | Purpose |
|---|---|
| data/raw/ | Exact original sources, dictionaries, original download manifest |
| data/processed/ | Joined and final analytical data (1827 x 23 final) |
| scripts/ | 18 numbered scripts |
| run_all.R | Master runner, creates unique isolated run |
| output/tables/ | Validation, descriptive, correlation, sensitivity, model and scenario results |
| output/figures/ | PNG and PDF descriptive/model figures |
| documentation/ | Provenance, codebook, audit, wrangling, EDA and model decisions, prompt log, replication evidence |
| report/static/ | Final LaTeX source for Overleaf |
| report/ | Compiled static report PDF and approved report draft |
| docs/index.html | Offline interactive report and published GitHub Pages entry point |
| presentation/ | Presentation PDF and storyboard |
| scratch/ | Temporary local prototype/reproduction copies; excluded from Git |

## Script table (actual run order)

Packages in each row are R-bundled; base is implicit throughout. No unlisted third-party dependency is required.

| Order / script | Purpose | Reads | Writes | R packages beyond base |
|---|---|---|---|---|
| 01 scripts/01_download.R | Acquire/verify exact analytical inputs and record dictionary hashes | data/raw/download_manifest.csv and data/raw | raw_manifest.csv, dictionary_manifest.csv; analytical inputs downloaded only when absent and checksum-verified; dictionary files obtained when absent if download succeeds | utils, tools |
| 02 scripts/02_plan_join.R | Verify proposed join keys/coverage and missing weather | five EPA zips; NOAA station CSV | documentation/join_plan.md (planning snapshot) | utils |
| 03 scripts/03_join.R | Approved left join; keeps all AQI dates | data/raw/download_manifest.csv and six raw inputs | fresno_joined.csv; wrangling_log.md | utils, tools |
| 04 scripts/04_audit.R | Raw/scoped profiles and quality checks | raw inputs; fresno_joined.csv | raw_column_audit.csv, audit_checks.csv, audit_missing_examples.csv | utils, stats |
| 05 scripts/05_clean.R | Select/convert/derive/lag approved 23 variables | fresno_joined.csv; wrangling_log.md | fresno_daily.csv; generated cleaning section of wrangling_log.md | utils, stats |
| 06 scripts/06_codebook.R | Generate data dictionary with counts and ranges | fresno_daily.csv | codebook.csv, codebook.md | utils |
| 07 scripts/07_validate.R | Raw hashes, dimensions, target, lag and missing-value checks | data/raw manifest/files, fresno_daily.csv, fresno_joined.csv, codebook.csv | validation_results.csv | utils, tools, stats |
| 08 scripts/08_eda.R | Numerical summaries for all 12 EDA questions | fresno_daily.csv | eda_01 through eda_12 tables (26 CSVs) | utils, stats |
| 09 scripts/09_correlation.R | Correlation matrix, pair counts, comparison with initial screen, heat map | fresno_daily.csv, codebook.csv | correlation_*.csv (5), correlation_heatmap.png | utils, stats, graphics, grDevices |
| 10 scripts/10_figure_style.R | Define palette, styles and simulation helpers | no input files | no standalone output; helper sourced by 11, 15, 16 | utils, graphics, grDevices |
| 11 scripts/11_eda_figures.R | 12 numbered report figures, palette sample and report-size heat map | 10, fresno_daily.csv, codebook.csv, EDA tables | 14 PNG/PDF pairs; figure_palette.csv, figure_palette_cvd.csv | utils, stats, graphics, grDevices |
| 12 scripts/12_q11_persistence_check.R | Compare fall weather groups by prior-day AQI | fresno_daily.csv | eda_11_persistence_check.csv | utils, stats |
| 13 scripts/13_q11_month_composition_check.R | Compare fall weather groups within month | fresno_daily.csv | eda_11_month_composition_check.csv | utils, stats |
| 14 scripts/14_q11_extreme_sensitivity_check.R | Compare with/without AQI >200, temporary only | fresno_daily.csv | eda_11_extreme_sensitivity_check.csv, eda_11_extreme_sensitivity_gaps.csv | utils, stats |
| 15 scripts/15_aqi_regression.R | Accepted numeric AQI OLS and verification | 10, fresno_daily.csv | model_aqi_*.csv (5); model AQI diagnostic PNG/PDF pairs (2) | utils, stats, graphics, grDevices |
| 16 scripts/16_unhealthy_lpm.R | Accepted linear probability OLS, raw probabilities, classification and verification | 10, fresno_daily.csv, numeric model predictions/exclusions | model_lpm_*.csv (6); model probability PNG/PDF pair | utils, stats, graphics, grDevices |
| 17 scripts/17_model_cases.R | Three hypothetical scenario predictions; validate arithmetic and ranges, no refit | both model coefficients and predictions | model_case_*.csv (3) | utils, stats |
| 18 scripts/18_interactive_export.R | Export verified interactive data and rebuild the embedded JSON block | fresno_daily.csv; saved EDA/model tables and codebook; docs/index.html | output/interactive_data.json; docs/index.html | utils, stats |

CSV tables are under output/tables/ unless their names identify data/processed/ or documentation/. The master script writes run logs and inventory only inside the isolated run.

## Verification status and caveats

Initial isolated test on 2026-12-22: 17/17 steps exit 0, 35.85 seconds, 98 generated files; 79 byte-for-byte matches. Both processed data files and all 53 numerical/model tables match exactly. All 18 PNGs match bytes; all 17 PDFs have different file hashes but identical raster render hashes at the tested 100 dpi. Six of eight generated documentation files match exactly: `raw_manifest.csv` differs only in verification timestamps; `join_plan.md` regenerated by script 02 is the original planning snapshot, not the later approved historical record, and must not overwrite the accepted documentation. The 157 pre-existing files checked before and after the isolated run were unchanged before the prompt-log addition. All 17 child R processes and master startup warned that LC_COLLATE, LC_CTYPE, LC_MONETARY and LC_TIME could not be set to C.UTF-8 on Windows; the run completed in locale C. The PDF renderer issued display-font warnings for Symbol/ArialUnicode in some renders; all raster comparisons completed and matched. No missing R dependencies or script failures were found; no fonts or software were changed. Full evidence: [replication review](documentation/replication_9_1_review.md) and [per-file comparison](documentation/replication_9_1_comparison.csv). This was a local test, separate from the formal fresh GitHub test. Final reports were pending at the date of this test.

Formal fresh GitHub copy test on 2026-12-23 (Prompt 9.3): a direct clone of published commit `2562aff51230822fa4b051f7765db1c7d8f73c74` into a temporary folder outside the project reproduced all 17 scripts without edits in 30.78 seconds, generating 98 files. All 90 analytical outputs matched (2 datasets, 53 tables, 18 PNGs byte-for-byte, and 17 PDF figures with identical rendered pages at 100 dpi). Of 8 generated documentation files, 6 matched exactly; only the verification timestamps in `raw_manifest.csv` and the planning snapshot versus approved history in `join_plan.md` differed. The same Windows locale and PDF display-font warnings were observed; no script failed. The original working repository was unchanged. Full evidence: [formal fresh-copy review](documentation/replication_9_3_review.md) and [98-row file-by-file comparison](documentation/replication_9_3_comparison.csv). Independent classmate reproduction using the README remains outstanding; Part 9 is not formally closed.

Local 18-step isolated test on 2026-12-24: all 18 scripts succeeded in 32.28 seconds; 100 outputs compared, 80 byte-identical, 17 PDF render matches and three explained documentation differences. The HTML and JSON matched exactly before the subsequent presentation-only reference-line correction. See [18-step review](documentation/replication_18_step_review.md), [100-row comparison](documentation/replication_18_step_comparison.csv) and [interactive audit](documentation/interactive_report_review.md). Independent classmate reproduction remains outstanding.

## Documentation and AI use

[Codebook](documentation/codebook.md); [wrangling log](documentation/wrangling_log.md); [audit](documentation/data_audit.md); [EDA plan](documentation/eda_plan.md); [original EDA expectations](documentation/eda_expectations_original.md); [revised EDA interpretations](documentation/eda_findings_revised.md); [independent Excel verification](documentation/eda_verification.md); [Q11 final interpretations and closed checkpoint](documentation/q11_prompt_6_3_final.md); [figure review](documentation/figure_review.md); [palette](documentation/figure_palette.csv); [interactive plan](documentation/interactive_plan.md); [model plan, accepted interpretations and scenario verification (Prompts 8.1-8.5 closed)](documentation/model_plan.md); [replication review](documentation/replication_9_1_review.md); [replication comparison](documentation/replication_9_1_comparison.csv); [prompt log](documentation/prompt_log.md).

## AI-use statement

AI tools, including ChatGPT and Claude, were used throughout this project. ChatGPT assisted with writing and running R scripts, data analysis, generating figures and tables, documentation, and reviewing interpretations. Claude was used as a sounding board to discuss analytical concepts, think through project decisions, and improve my understanding of the material.

I was responsible for selecting the project topic, developing the research questions and expectations, reviewing the analytical process, and writing and approving the final interpretations and recommendations. I also independently checked six selected descriptive statistics using Excel. AI-generated work was reviewed throughout the project, and the prompt log documents the assistance and review process.

Model limitations: Both models use the same 1,819 complete cases; their results are historical in-sample fits. The linear probability model retains estimates outside [0,1] and misses many observed unhealthy days at cutoff 0.5. Neither model should be a standalone advisory tool. No causal claims or verified future performance.