# First million real trip records
Evidence: https://github.com/anjalig90/enterprise-mobility-decision-intelligence/actions/runs/47459192450
January 2024 sequential subset, not representative of month. Source 19,663,930 rows. Loaded 1,000,000; rerun already loaded 1,000,000. Count reconciliation passed.
| Provider code | Trips | Base fare USD | Driver pay USD | Mean valid wait minutes |
|---|---:|---:|---:|---:|
| HV0003 | 694261 | 19629058.64 | 14735236.07 | 5.592456 |
| HV0005 | 305739 | 7582092.10 | 6210661.91 | 6.325558 |
Quality: missing pickup 0; reversed trip 0; reversed wait 8865; nonpositive distance 236; negative fare 11; missing fare 0. Categories may overlap. No corporate profit inferred. Provider names not yet mapped.
EXPLAIN ANALYZE: Jan 1 base fare sum, parallel sequential scan, 82.883 ms execution, 0.220 ms planning, 13340 shared buffer hits. Single run, no comparative speedup claim. Temporary CI database.
