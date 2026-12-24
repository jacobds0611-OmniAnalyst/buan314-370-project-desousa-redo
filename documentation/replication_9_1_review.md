# Prompt 9.1 — Master script and isolated replication review

Date: 2026-12-22 (America/Los_Angeles). Analyst: Jacob de Sousa. Approval: proceed with protective approach, review all 17 scripts, do not overwrite/delete/reorganize existing files without asking, isolate the test, report issues, no GitHub commit/push.

## Implementation

Reviewed existing scripts/01_download.R through scripts/17_model_cases.R before creating new root run_all.R. No numbered script was changed. The master runs a new clean Rscript --vanilla process for each numbered script in numeric order, prints success/timing and writes logs; it stops on a nonzero exit. It copies source raw files, README and numbered scripts only into a unique scratch/replication_* folder, creates empty output/doc folders, and regenerates from raw files. It never writes run outputs over accepted project artifacts.

Actual command (from repository root): Rscript --vanilla run_all.R, using installed Windows Rscript.exe at R 4.6.2 (2026-10-29 ucrt). All required packages bundled with R (base, utils, tools, stats, graphics, grDevices, version 4.6.2); no third-party package/install needed. RStudio was not used for the test. Locale C.

## Test result

Isolated folder: scratch/replication_2a87d97511e. Total elapsed 35.85 seconds; 17 of 17 scripts exit code 0; 98 generated files. No prior data/processed or analytical outputs were copied. Logs in run_logs/, step_status.csv, generated_files.csv, run_info.txt. First run is local, not the Part 9.3 fresh GitHub test. Per-file output list with original/regenerated hashes and match status: documentation/replication_9_1_comparison.csv.

| Order | Script | Seconds | Exit code |
|---:|---|---:|---:|
| 1 | 01_download.R | 6.04 | 0 |
| 2 | 02_plan_join.R | 5.83 | 0 |
| 3 | 03_join.R | 6.15 | 0 |
| 4 | 04_audit.R | 9.8 | 0 |
| 5 | 05_clean.R | 0.34 | 0 |
| 6 | 06_codebook.R | 0.25 | 0 |
| 7 | 07_validate.R | 0.370000000000001 | 0 |
| 8 | 08_eda.R | 0.439999999999998 | 0 |
| 9 | 09_correlation.R | 0.810000000000002 | 0 |
| 10 | 10_figure_style.R | 0.209999999999997 | 0 |
| 11 | 11_eda_figures.R | 3.06 | 0 |
| 12 | 12_q11_persistence_check.R | 0.220000000000006 | 0 |
| 13 | 13_q11_month_composition_check.R | 0.229999999999997 | 0 |
| 14 | 14_q11_extreme_sensitivity_check.R | 0.280000000000001 | 0 |
| 15 | 15_aqi_regression.R | 0.700000000000003 | 0 |
| 16 | 16_unhealthy_lpm.R | 0.57 | 0 |
| 17 | 17_model_cases.R | 0.289999999999999 | 0 |

## Comparison and discrepancies

- Processed data: 2/2 byte-identical.
- Numerical, model and scenario tables: 53/53 byte-identical.
- Figures: 18/18 PNG byte-identical; 17 PDF byte hashes differ. Both versions of each PDF were rendered using pdftoppm at 100 dpi; 17/17 rendered PNG hashes match. This establishes identical rendered appearance at that resolution, not identical PDF bytes. PDFs carry generation metadata and can differ between runs.
- Generated documents: 6/8 byte-identical. raw_manifest.csv differs only in UTC verification timestamps (verified by comparing all other fields); join_plan.md differs because script 02 generates the original approval-pending join planning snapshot. The accepted join plan has additional real review/approval and join-execution history. It must remain intact; do not overwrite with the generated snapshot. No fix attempted or necessary to the analytical outputs.
- Overall 79/98 exact byte matches; 17 further figure render matches; 2 documented non-numerical differences.
- All 17 child R processes (and master startup) warned that LC_COLLATE, LC_CTYPE, LC_MONETARY, and LC_TIME could not be set to C.UTF-8. Run completed with locale C. No missing dependency or script failure. PDF renderer issued display-font warnings for Symbol/ArialUnicode in some renders; all PDF raster comparisons completed and matched. No fonts or other software changed.
- 157 pre-existing project files were hashed before the work (data, documentation, output, scripts, docs, report, presentation and project root files) and verified unchanged after the run, before the planned prompt-log addition. New files added separately; original README remains unchanged.

## README draft and outstanding decisions

The complete proposed README is scratch/prompt_9_1_review/README_proposed.md. It includes project title/name, proposal's three working statements, source links and documented licensing caveats, 5 run steps, software, folder map, all 17 script rows, observed runtime and AI-assistance draft. Existing README is intentionally not overwritten. Proposed README replacement requires explicit approval; pending static report, interactive report, slides and recording links, final student problem statements and AI-use statement remain clearly marked pending. Exact original retrieval date and source-specific redistribution permissions remain unverified in provenance; no broad license certification. Do not confuse the local test with GitHub fresh-copy validation. Prompt 9.2 software record and Prompt 9.3 remain unstarted.