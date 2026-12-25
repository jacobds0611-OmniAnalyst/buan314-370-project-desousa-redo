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

## Licensing / citation - source-specific review

Review documented 2026-12-23 (America/Los_Angeles), from official publisher guidance reviewed for the redo project's Prompt 9.3 preparation. This is the guidance review date, not the original data retrieval date.

### EPA AirData: five Daily AQI by County annual archives (2020-2024)

EPA's dataset-specific [AirData permission FAQ](https://www.epa.gov/outdoor-air-quality-data/do-i-need-request-permission-use-monitoring-data-and-graphics-airdata) states: "The ambient monitoring data in EPA’s Air Quality System (AQS) are public domain." EPA also permits free download and use without requesting permission. Its [Obtaining AQS Data](https://www.epa.gov/aqs/obtaining-aqs-data) identifies the pre-generated AirData AQI files as AQS extracts. This supports academic use and redistribution of the exact five annual nationwide county AQI data archives used here (and the Fresno County subset and derived data), with attribution. This finding applies to these AQS data, not every EPA publication or website component.

Suggested dataset citation: U.S. Environmental Protection Agency (EPA), Air Quality System (AQS), AirData: Daily AQI by County, annual extracts for 2020-2024, Fresno County, California (state 06, county 019), https://aqs.epa.gov/aqsweb/airdata/download_files.html . Exact files and checksums are in the original manifest; original retrieval date UNVERIFIED. The permission FAQ does not prescribe a particular citation format. Distinguish the author's derived analysis from official EPA data.

### NOAA NCEI: GHCN-Daily station USW00093193

NOAA NCEI's [GHCN-Daily product page](https://www.ncei.noaa.gov/products/land-based-station/global-historical-climatology-network-daily) describes station-level observations and ongoing revisions. Its [dataset-specific documentation](https://www.ncei.noaa.gov/pub/data/cdo/documentation/GHCND_documentation.pdf) allows research, educational and other noncommercial uses of the referenced international data and identifies a restriction specifically for non-US locations: "For non-U.S. locations data, the data or any derived product shall not be provided to other users" (the provision also addresses commercial re-export). The archived CSV is for USW00093193, Fresno Yosemite International, California, United States, not a non-US location. No prohibition on redistribution of this US-station CSV for the project's academic purpose was identified in the reviewed dataset-specific documentation.

The [GHCN-Daily metadata](https://www.ncei.noaa.gov/metadata/geoportal/rest/metadata/item/gov.noaa.ncdc:C00861/html), under Use Constraints, specifies dataset and article citations and no-warranty terms. [NOAA copyright guidance](https://library.noaa.gov/blogs/news-research-highlights/question-of-the-quarter-noaacopyright) explains the public-domain status of federal works and the need to check third-party rights. These sources and the US-station scope support retaining the exact US-station CSV for academic replication with attribution. No claim is made that all GHCN-Daily or NOAA material is public domain or that the archived CSV has a separately identified CC0 license.

Dataset citation (publisher-preferred bibliographic details): Menne, M. J., Durre, I., Korzeniewski, B., McNeill, S., Thomas, K., Yin, X., Anthony, S., Ray, R., Vose, R. S., Gleason, B. E., and Houston, T. G. (2012). Global Historical Climatology Network - Daily (GHCN-Daily), Version 3. NOAA National Climatic Data Center. Subset: USW00093193, Fresno Yosemite International station CSV; project analysis period 2020-2024. https://doi.org/10.7289/V5D21VHZ . Original access date and exact daily build/version UNVERIFIED. Documentation version 3.35 was viewed on 2026-12-17; this does not establish the archived data build.

Accompanying methods article: Menne, M. J., Durre, I., Vose, R. S., Gleason, B. E., and Houston, T. G. (2012). An Overview of the Global Historical Climatology Network-Daily Database. Journal of Atmospheric and Oceanic Technology, 29, 897-910. https://doi.org/10.1175/JTECH-D-11-00103.1 .

### Archived publisher documentation and limitations

- EPA FileFormats.html and NOAA readme.txt are source documentation, separate from the analytical data. Cite their URLs in Original sources. The EPA [disclaimer catalogue](https://www.epa.gov/web-policies-and-procedures/epa-disclaimers) notes that individual documents can have different copyright conditions; general noncommercial educational distribution guidance is not a blanket license.
- Read-only inspection of the exact archived EPA FileFormats.html found third-party embedded JavaScript notices: the table-of-contents generator (Mihai Bazon, modified by Troy D. Hanson and Stuart Rackham) refers to the GNU GPL and preservation of the notice; Peter Jipsen's ASCIIMathML code specifies GPL version 2 or later. The archived file and its notices remain intact. The AQS data public-domain statement does not cover those scripts. Confirm any applicable GPL redistribution requirements for the intact HTML file during the publication checklist before pushing it; no compliance conclusion for those components is asserted here.
- The archived NOAA readme.txt version 3.35 lists both preferred citations above. Read-only inspection did not reveal a separate restrictive copyright notice in that text. Retain attribution; do not treat this as permission for all NOAA third-party material.
- Do not imply agency endorsement. NOAA metadata disclaims guarantees of data accuracy, reliability and completeness; both datasets may be revised. These findings are not a substitute for complete provenance or a successful fresh-copy test. They do not grant a license for the analyst's code, reports or third-party components.

Decision for replication preparation: dataset-specific academic use and redistribution evidence is documented. Retain the untouched six verified analytical inputs and manifests. Third-party HTML documentation license compliance remains a specific pre-publication check, separate from the AQS and US-station data permissions.

## Remaining verification
- R attempted both official dictionary downloads but encountered SSL connection errors. The student manually downloaded the documents on 2026-12-17; the exact saved files were copied from Downloads into data/raw and confirmed by document title/contents. Dictionary hashes and byte counts appear in dictionary_manifest.csv. EPA FileFormats.html is 147724 bytes, MD5 eef3c2e9a91ff7bab95e19afdb5d21ed; NOAA readme.txt is 29587 bytes, MD5 59ff22601aacacf3b057795ee7767e36 (v3.35).
- Original exact retrieval date is not recorded in the supplied manifest. Confirm from student records if possible.
- scripts/02_plan_join.R verified the date keys independently: 1827 distinct calendar dates per source, zero duplicates and zero unmatched dates. Join plan saved in documentation/join_plan.md; student approved the join, executed by scripts/03_join.R. Expected and actual row count 1827; intermediate has 121 columns. No imputation or deletion of missing observations.



### Retrieval-date evidence (reviewed December 24, 2026)

All five archived EPA ZIP members carry an internal modification date of June 26, 2026. The archived NOAA station CSV ends with an observation dated November 22, 2026. The student supplied the verified archived files on December 17, 2026. Claude's independent review reports an earlier November 30, 2026 upload of these files, but the original upload record and file identity have not been independently verified here. These are evidence of archive/content dates and a documented possession date, not exact publisher download timestamps. Plausible acquisition windows are June 26 to December 17 for EPA and November 22 to December 17 for NOAA, assuming the dated archive contents were not subsequently modified; the reported November 30 upload may narrow the upper bound for NOAA if confirmed. Original retrieval dates and exact NOAA daily build remain UNVERIFIED.
