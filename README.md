# Fresno County Air Quality: A Descriptive and Predictive Analysis
Jacob de Sousa | BUAN 314-370

Project status: in progress. One row represents a calendar day in Fresno County, California, 2020–2024.

## Repository
https://github.com/jacobds0611-OmniAnalyst/buan314-370-project-desousa-redo

## Deliverables
- Proposal: [documentation/proposal.md](documentation/proposal.md)
- Static PDF: pending
- Interactive report and GitHub Pages URL: pending
- Presentation slides and recording: pending
- Postmortem: [documentation/postmortem.md](documentation/postmortem.md)

## Reproduction
R. Numbered scripts and master script will be added after approval of the data preparation plan.

## Script table
| Script | Purpose | Inputs | Outputs |
|---|---|---|---|
| scripts/01_download.R | Verify exact raw files and source dictionaries | data/raw and original manifest | documentation/raw_manifest.csv; documentation/dictionary_manifest.csv |
| scripts/02_plan_join.R | Read-only date-key and missing-weather checks | Verified raw files | documentation/join_plan.md |

## AI use
ChatGPT is the coding assistant. The analyst chooses research questions, decisions, data changes and interpretation; the prompt log records the actual collaboration. Final statement pending.



## Additional analysis scripts
| Script | Purpose | Inputs | Outputs |
|---|---|---|---|
| scripts/03_join.R | Approved date join | Exact verified raw files | data/processed/fresno_joined.csv; documentation/wrangling_log.md |
| scripts/04_audit.R | Profile every source and intermediate column | Raw and joined files | output/tables/raw_column_audit.csv; audit_checks.csv; audit_missing_examples.csv |

| scripts/05_clean.R | Apply approved selection, unit conversion, derivation and lags | Joined data | data/processed/fresno_daily.csv; documentation/wrangling_log.md |
| scripts/06_codebook.R | Compute all 23 codebook entries | Final analytical data | documentation/codebook.md; documentation/codebook.csv |
| scripts/07_validate.R | Validate raw bytes, dimensions, categories, target, lags and missing values | Raw files, analytical data, codebook | output/tables/validation_results.csv |
