# 18-step isolated local reproduction — 2026-12-24

Ran the installed R 4.6.2 executable with --vanilla and run_all.R from the redo project. The master runner created an isolated copy at scratch/replication_40ec7b221d3a. All 18 numbered scripts exited successfully in 32.28 seconds, generating 100 tracked outputs. Original analysis files were not changed.

| Comparison | Files |
|---|---:|
| Byte-identical | 80 |
| Different PDF bytes, identical 100-dpi rendered comparison | 17 |
| Explained documentation differences | 3 |
| Total | 100 |

The 80 exact matches include both processed files, 53 numerical tables, 18 PNGs, five generated documentation files, the interactive JSON and standalone HTML. All 17 regenerated PDF figures rendered identically at 100 dpi. The three documented differences are: raw_manifest.csv (verification timestamps); join_plan.md (generated approval-pending snapshot versus historically approved plan); and wrangling_log.md (generated log lacks the later manually documented Prompt 11.1 appendix). The last two were examined by diff; preserve the historical originals. No unexplained numerical or visual reproduction differences identified.

Complete file-level evidence: [100-row comparison](replication_18_step_comparison.csv). Original and regenerated MD5 values are recorded. The exact HTML SHA-256 is 51451DCC9FD1D61C209E43CA63E0ED7D2CB7185FBD63E979CFDF9B1FCE50A493; JSON SHA-256 is A985B11A664CFC6992F059BEBD8B67896B061E36666986BF46F98035F42E50C0.

Warnings: known R C.UTF-8 startup locale warnings (four categories); PDF rasterization font warnings for Symbol and ArialUnicode, with identical rendered comparisons nonetheless. No script failed.

This is a local isolated 18-step test, not a second formal fresh GitHub copy test. The earlier formal 17-step test remains separately documented. Independent classmate reproduction remains outstanding. No commit or push.
