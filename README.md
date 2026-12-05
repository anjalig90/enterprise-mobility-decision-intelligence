# Enterprise Mobility & Business Decision Intelligence

Independent NYC TLC public-data portfolio case study. No affiliation with ride-sharing companies.

## Verified results
- 60,303,866 trip records aggregated across January–March 2024.
- One million records reconciled in PostgreSQL and Spark Delta.
- [150 SQL queries execution-validated](docs/validation/sql-results.md).
- [Forecast evaluation](docs/validation/ml-results.md): random forest MAE 22,688 trips versus naive 68,189 on 19 retrospective holdout days; not a future guarantee.
- [Architecture and ERD](docs/architecture.md).

## How the system works

```mermaid
flowchart TD
 A[Official TLC Parquet] --> B[PyArrow historical aggregation]
 A --> C[PostgreSQL ingestion]
 A --> D[Spark Bronze]
 D --> E[Delta Silver]
 E --> F[Delta Gold]
 C --> G[Warehouse views]
 G --> H[150 SQL queries]
 B --> I[Finance and forecasting]
 I --> J[Excel and PowerPoint]
 I --> K[Streamlit and API]
 I --> L[BI extracts]
```
```mermaid
erDiagram
 INGESTION_BATCH ||--o{ TRIP : contains
 PROVIDER ||--o{ TRIP : serves
 ZONE ||--o{ TRIP : pickup
 ZONE ||--o{ TRIP : dropoff
 INGESTION_BATCH {
 bigint batch_id PK
 date source_month
 text source_sha256 UK
 }
 TRIP {
 bigint batch_id PK,FK
 bigint source_row PK
 text provider_code FK
 integer pickup_zone FK
 integer dropoff_zone FK
 }
 PROVIDER {
 text license_code PK
 }
 ZONE {
 integer zone_id PK
 }
```
PostgreSQL and Spark independently validated on one million records; PyArrow historical aggregation processed 60.3M. API serves generated files, not live database. No Databricks workspace execution claimed.


## Dashboards and executive reporting

| Deliverable | Access | Status |
|---|---|---|
| Streamlit — ten analytical pages | [Open dashboard](https://enterprise-mobility-decision-intelligence.streamlit.app/) · [Application code](dashboards/app.py) | 10 application tests passed; hosted runtime not independently verified |
| Tableau — five dashboards | [Design specification](docs/tableau-dashboard.md) · [Public profile](https://public.tableau.com/app/profile/anjali.manju.gowda/vizzes) | Published per owner; individual visualization URL pending |
| Excel management workbook | [Reporting artifact](https://github.com/anjalig90/enterprise-mobility-decision-intelligence/actions/runs/47462720751/artifacts/15907067798) | Published; structural checks passed |
| Executive PowerPoint | [Reporting artifact](https://github.com/anjalig90/enterprise-mobility-decision-intelligence/actions/runs/47462720751/artifacts/15907067798) | Published; structural checks passed |

### Run the dashboard locally
```sh
pip install -r dashboards/requirements.txt
streamlit run dashboards/app.py
```
Run from repository root. No raw data download required. For free Streamlit Community Cloud select this repository, main branch and dashboards/app.py.

### Published aggregate inputs
- [Daily BI CSV](historical/daily_bi.csv)
- [Financial results and scenarios](historical/finance.json)
- [Forecast and decision results](historical/decision.json)

## Documentation
[Finance methodology](docs/finance.md) · [BI guide](docs/bi-guide.md) · [Support and UAT](docs/support-runbook.md) · [Data governance](docs/governance.md) · [Data usage](docs/data-usage.md) · [Interview guide](docs/interview-guide.md)

## Scope and limitations
Final scope is Q1 2024, five Tableau dashboards, Streamlit, Excel, PowerPoint and screenshots. Native Power BI and hosted Databricks are outside final scope. Raw data is not redistributed. Passenger base fares are not corporate revenue; fare less driver pay is not profit. Costs, elasticity and experiments are hypothetical. Source: [NYC TLC](https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page).

## Dashboard gallery

[Live Streamlit application](https://enterprise-mobility-decision-intelligence.streamlit.app/) · [Tableau Public portfolio](https://public.tableau.com/app/profile/anjali.manju.gowda/vizzes)

### Executive
![Executive](docs/screenshots/01-executive.png)

### Financial performance
![Financial performance](docs/screenshots/02-financial-performance.png)

### Provider comparison
![Provider comparison](docs/screenshots/03-provider-comparison.png)

### Daily operations
![Daily operations](docs/screenshots/04-daily-operations.png)

### Budget variance
![Budget variance](docs/screenshots/05-budget-variance.png)

### Pricing simulator
![Pricing simulator](docs/screenshots/06-pricing-simulator.png)

### Forecast evaluation
![Forecast evaluation](docs/screenshots/07-forecast-evaluation.png)

### Experiment design
![Experiment design](docs/screenshots/08-experiment-design.png)

### Data quality
![Data quality](docs/screenshots/09-data-quality.png)

### Methodology
![Methodology](docs/screenshots/10-methodology.png)

## Download executive reports
- [Excel workbook](deliverables/management.xlsx)
- [PowerPoint presentation](deliverables/executive.pptx)
- [Rendered Office previews](docs/report-previews)

Screenshots captured from the locally running Streamlit application. Office previews generated; human visual review pending.
