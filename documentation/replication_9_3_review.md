# Prompt 9.3 - Formal fresh GitHub copy test

Test date: 2026-12-23 (America/Los_Angeles). Documentation recorded after Jacob de Sousa approved the test results and the four documentation updates. This record distinguishes the completed formal test from the previous local Prompt 9.1 test and the initial scratch-folder attempt.

## Method and published commit

- Repository: https://github.com/jacobds0611-OmniAnalyst/buan314-370-project-desousa-redo, branch main, published commit `2562aff51230822fa4b051f7765db1c7d8f73c74`. The direct GitHub clone succeeded without authentication prompts; its working tree started clean.
- Before the formal test, an initial direct GitHub clone inside the original ignored scratch directory ran successfully (30.87 seconds). It does not count as the formal test because the assignment requires a new temporary folder outside the project. The formal clone was obtained directly from GitHub into the Windows temporary directory `BUAN314_redo_prompt_9_3_20261223_234217`; no files were copied from the original working project to the formal clone. Both folders were retained, not deleted, pending the student's instruction.
- Following the README, used installed R 4.6.2 (2026-10-29 ucrt), `Rscript --vanilla run_all.R` (full executable path on Windows), from the fresh clone's repository root. Confirmed standard packages base, utils, tools, stats, graphics and grDevices at 4.6.2; no package installations or edits required. Locale C. The runner generated its own isolated `scratch/replication_62a4683960d4` directory using the clone's raw inputs, README and numbered scripts, not prior outputs.
- All 11 non-placeholder archived raw files (including both licensing files) checked against the original project matched byte-for-byte. Logs in the formal run's `run_logs/` record step status, timings, generated paths/hashes and software version. The original project was not modified during the test; the formal clone remained clean against Git.

## Results

17 of 17 numbered scripts ran with exit code 0, total elapsed 30.78 seconds, 98 regenerated files. The comparison enumerates all published analytical outputs. Original comparison table copied without change: [98-row comparison](replication_9_3_comparison.csv). MD5 hashes and each output's match status are recorded in that CSV.

| Output type | Count | Outcome |
|---|---:|---|
| Processed datasets | 2 | Byte-identical |
| Numerical, model and scenario tables | 53 | Byte-identical |
| PNG figures | 18 | Byte-identical |
| PDF figures | 17 | All rendered pages identical at 100 dpi, not byte-identical |
| Generated documentation | 8 | Six exact, two explained differences |
| Total | 98 | 79 exact bytes; 17 rendered matches; 1 substantive manifest match; 1 expected historical documentation difference |

All 90 analytical outputs reproduced successfully. There was no failed analysis or unexpected numerical discrepancy. PDF comparison used `pdftoppm` at 100 dpi, comparing raster hashes for each page; this verifies rendered appearance at that resolution, not byte identity. The PDF bytes vary between runs, consistent with generation metadata differences noted in Prompt 9.1. `raw_manifest.csv` differs only in the `recorded_utc` verification timestamps; every other field matched. The generated `join_plan.md` is the original script 02 approval-pending planning snapshot; the accepted original contains student approval, missing-value review and executed-join history. Do not replace the approved historical record with the generated snapshot.

## Warnings and status

- R startup locale warnings for LC_COLLATE, LC_CTYPE, LC_MONETARY, LC_TIME (C.UTF-8 could not be set) recurred; clean runs completed in locale C. PDF display-font warnings recurred during the rendered comparisons, which nevertheless all matched. No software was installed and no script was changed to suppress warnings.
- A comparison-command syntax typo occurred before the comparison file was generated, then the command was corrected. Raw manifest comparison classification was confirmed using `recorded_utc` as the sole differing field before the final 98-row evidence table was saved. No test or analysis was rerun to document these results.
- Formal fresh-copy reproduction: PASS. Independent classmate reproduction using the README: OUTSTANDING / NOT VERIFIED. Part 9 cannot be formally closed until the remaining checkpoint is addressed.
- No analytical files, published data, scripts, figures, calculations or existing results were changed. The new documentation is local only; no commit/push or Part 10 work was undertaken at this documentation step.
