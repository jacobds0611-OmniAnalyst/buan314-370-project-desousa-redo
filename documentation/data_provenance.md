# Data provenance — Part 4: raw data files and documentation verified

## Original sources
- EPA Air Quality System (AQS), AirData, Daily AQI by County, annual nationwide extracts 2020–2024. Each record concerns one county/date with reported air quality. AQS receives monitoring measurements from reporting agencies; the county AQI is based on the highest valid reported AQI for the day. Source landing page: https://aqs.epa.gov/aqsweb/airdata/download_files.html ; format documentation: https://aqs.epa.gov/aqsweb/airdata/FileFormats.html ; county level AQI description: https://aqs.epa.gov/aqsweb/documents/aqi/aqi_data.html .
- NOAA National Centers for Environmental Information, Global Historical Climatology Network-Daily station USW00093193, Fresno Yosemite International. The actual source is NOAA's station CSV, not the separately available DLY fixed-width format. One row represents a station/date. Station metadata: https://www.ncei.noaa.gov/cdo-web/datasets/GHCND/stations/GHCND:USW00093193/detail ; source file: https://www.ncei.noaa.gov/data/global-historical-climatology-network-daily/access/USW00093193.csv ; dictionary: https://www.ncei.noaa.gov/pub/data/ghcn/daily/readme.txt .

## Acquisition and verification
The first R download attempt on 2026-12-17 failed with an SSL connection error. Student supplied original files and download_manifest.csv. The source copies were found in the original local project's raw directory; all six MD5 checksums agreed exactly with the supplied manifest before copying the unmodified originals. R scripts/01_download.R verified all dimensions and checksums after copying.

| File | Rows (actual and expected) | Columns | MD5 |
|---|---:|---:|---|
| daily_aqi_by_county_2020.zip | 325136 | 10 | c489f6f456ca9f0b0c8ddf0af7fa7830 |
| daily_aqi_by_county_2021.zip | 326536 | 10 | 4fb996179c7e4f05024253e11cef591b |
| daily_aqi_by_county_2022.zip | 324751 | 10 | cafc44b3a0a6b8e98805f1efee211920 |
| daily_aqi_by_county_2023.zip | 325707 | 10 | e5f57c51a8d06aa0f54d6d20d6a2b2d4 |
| daily_aqi_by_county_2024.zip | 329597 | 10 | 01ca31ff43dd595c046fba256ae5137c |
| USW00093193.csv | 30291 | 112 | 37b9c8cb57aecadd4a39e0c1a854b86f |

The original manifest records URLs, MD5 and dimensions, not the time of original retrieval (UNVERIFIED). raw_manifest.csv records verification UTC time, actual dimensions, sizes and hashes. EPA landing page listed the same five national file row counts as of 2026-06-25. NOAA row count was independently matched to the provided original manifest, not a publisher landing-page row count. USW00093193 station ID and name were verified from NOAA's station page.

## Coverage / limits
The target population is Fresno County calendar days during 2020–2024. The EPA data represent county maximum recorded AQI, not person-level exposure; monitor coverage can differ daily. NOAA data describe point-station observations and not forecast conditions or all parts of the county. Historical records can be revised by the publisher. Use the previous day's observed weather only in the predictive specification, subject to timing availability.

## Licensing / citation
EPA educational/scientific use guidance: https://www.epa.gov/web-policies-and-procedures/epa-disclaimers . NOAA federal works generally public domain, subject to third-party exceptions: https://library.noaa.gov/blogs/news-research-highlights/question-of-the-quarter-noaacopyright . Check source-specific restrictions when resolving the documentation copies.
Suggested NOAA citation: Menne, M. J., et al. (2012). Global Historical Climatology Network - Daily (GHCN-Daily), NOAA NCEI. https://doi.org/10.7289/V5D21VHZ. Documentation version 3.35 viewed 2026-12-17; original data retrieval date UNVERIFIED.

## Remaining verification
- R attempted both official dictionary downloads but encountered SSL connection errors. The student manually downloaded the documents on 2026-12-17; the exact saved files were copied from Downloads into data/raw and confirmed by document title/contents. Dictionary hashes and byte counts appear in dictionary_manifest.csv. EPA FileFormats.html is 147724 bytes, MD5 eef3c2e9a91ff7bab95e19afdb5d21ed; NOAA readme.txt is 29587 bytes, MD5 59ff22601aacacf3b057795ee7767e36 (v3.35).
- Original exact retrieval date is not recorded in the supplied manifest. Confirm from student records if possible.
- scripts/02_plan_join.R verified the date keys independently: 1827 distinct calendar dates per source, zero duplicates and zero unmatched dates. Join plan saved in documentation/join_plan.md; student approved the join, executed by scripts/03_join.R. Expected and actual row count 1827; intermediate has 121 columns. No imputation or deletion of missing observations.


