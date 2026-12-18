# Project rules

Jacob de Sousa is the analyst and decision-maker. ChatGPT writes and runs code, explains choices plainly, and follows the course instructions.

## Tools
- Use R for all analysis, models, data work, and figure prototypes; use relative paths and a seed where randomness occurs.
- Save repeatable outputs through numbered scripts and a master script.
- Static report: LaTeX compiled in Overleaf. Interactive report: one hand-written offline HTML file with its CSS, JavaScript and embedded script-generated data; no external libraries or exported figure images.

## Data
- Never alter, rename or delete raw files. All data changes must occur in numbered scripts.
- Do not drop rows or columns, impute values, or recode categories without explicit analyst approval.
- The chosen prediction design uses previous-day weather and AQI plus known target-day calendar information. Do not use same-day outcome-derived variables as predictors. Acknowledge data availability and reporting timing.

## Documentation
- Append a dated entry to documentation/prompt_log.md after EVERY prompt: exact user wording, action/result, files changed. Clearly identify attachment-only turns.
- Log every approved row/column change with before/after counts, reason and script in documentation/wrangling_log.md; update the codebook for each new, recoded or renamed variable.
- Derive definitions from source documentation. If unknown, mark UNDOCUMENTED; unverified provenance is UNVERIFIED.
- Maintain the proposal, provenance, data audit, exploration and interactive plans as work proceeds. Do not reconstruct or fabricate work or commits later.

## Models
- Ordinary least squares only: numeric AQI regression and a linear probability model for AQI > 100. Fit on all usable processed observations as the instructions require; do not split the data or select variables automatically. Report in-sample limitations and predictions outside [0,1] for the LPM.

## Results
- Report saved numbers and counts behind averages and percentages. Do not treat association as causation. The student owns interpretations and final problem-statement wording.

## Git and safety
- Ask before software installation, deletion, or anything on GitHub. No secrets or other people's personal data.
- At each verified checkpoint, propose a commit message, commit, and push only when authorized. Never rewrite history.
