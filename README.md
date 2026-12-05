# Enterprise Mobility & Business Decision Intelligence

Independent NYC TLC mobility case study, inspired by ride-sharing business questions. No affiliation with Uber or Lyft.

## Status
Phase 1 ingestion and profiling code published. Historical processing, database, models and dashboards are planned, not completed.

## Source
[NYC TLC trip records](https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page)

## Quick start
```sh
python -m pip install -r requirements.txt
python -m pytest -q
python -m src.ingest --month 2024-01 --limit 1000000
```
The full monthly Parquet file is downloaded even when profiling is limited. The first million rows are a development subset, not a representative random sample. Raw data stays local.

## Scope
[Business requirements and roadmap](docs/requirements.md). Historical target: 2024–2025, subject to compute and storage. Corporate revenue, profit, individual driver utilization and causal elasticity are not observed. Financial scenarios and experiments will be explicitly modeled.
