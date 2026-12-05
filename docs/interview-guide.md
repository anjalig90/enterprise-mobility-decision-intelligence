# Interview and reproduction guide
1. Why separate raw and curated data? Preserve provenance and isolate transformations.
2. Why batch checksum and row ordinal? Stable source-level grain and repeat-load control.
3. Why a logical fact view? Avoid duplicating storage.
4. Why weighted averages? Avoid averaging groups of unequal size.
5. Why index-only scan? Included fare enables retrieval without heap access when visibility permits.
6. Why not claim 68.2% production improvement? Single benchmark with differing cache/vacuum conditions.
7. Why decimal currency? Reduce binary floating-point aggregation errors.
8. Why chronological holdout? Prevent future observations entering training.
9. Why not claim profit? Passenger fares and driver payments omit company costs and accounting.
10. Why not estimate causal elasticity? Observational price and demand share confounders.
11. Why use Delta month replacement? Repeatable partition refresh; avoid replacing full data with a sample.
12. Why preserve anomalies? Investigation and transparent quality reporting.
Reproduce: clone, install requirements, run pytest, ingest January subset, apply SQL and load PostgreSQL, run Spark pipeline separately, aggregate full months, generate finance/decision reports, export workbook and presentation, launch dashboard and API. Inspect workflow logs and reconcile totals before presenting results.
