# Enterprise Mobility & Business Decision Intelligence

**[Launch the interactive Streamlit dashboard](https://enterprise-mobility-decision-intelligence.streamlit.app/)** | [Tableau Public portfolio](https://public.tableau.com/app/profile/anjali.manju.gowda/vizzes)

## Project Overview

Enterprise Mobility & Business Decision Intelligence is an end-to-end analytics and business intelligence project designed to evaluate urban mobility performance, financial trends, operational efficiency and demand patterns.

Leveraging over **60.3 million publicly available trip records** from the New York City Taxi and Limousine Commission (NYC TLC), the project integrates data engineering, relational database management, dimensional modeling, advanced SQL analytics, financial planning, predictive modeling and interactive business intelligence dashboards.

The solution demonstrates how large-scale transportation data can be transformed into actionable business insights to support strategic planning, operational monitoring, pricing scenario evaluation and data-driven decision-making.

Developed as an independent analytical case study, the project uses publicly available transportation data and explicitly distinguishes observed historical performance from hypothetical financial scenarios. It is not affiliated with, endorsed by or representative of any commercial ride-sharing company.

## Business objectives and questions addressed

The objective is to transform public urban mobility records into decision-oriented analytics for executive reporting, finance, operations, pricing and demand planning.

| Business area | Analytical question |
|---|---|
| Executive reporting | How do recorded trip volumes and fare values change month over month? |
| Financial analytics | How do recorded fares and driver payments vary across periods and providers? |
| FP&A | How does recorded fare value compare with an assumed flexible budget? |
| Pricing | How do modeled price changes affect demand and operating results under stated assumptions? |
| Operations | How do recorded wait times, trip durations and demand vary by time and zone in the limited warehouse dataset? |
| Forecasting | Which evaluated model achieves the lowest chronological holdout error? |
| Decision support | Which modeled price maximizes operating results subject to a minimum demand constraint? |
| Data quality | Which missing values, negative fares and invalid timestamps require investigation? |
| Data engineering | Can ingestion and aggregation reconcile source counts and support repeatable processing? |
| Database performance | Does a covering index improve the measured analytical query? |
| BI | How can observed metrics and modeled scenarios be communicated through interactive dashboards? |

The full-quarter aggregation covers 60,303,866 records; detailed PostgreSQL and Spark validation uses a separate one-million-record subset. Pricing, costs, budgets and proposed experiments are hypothetical, not verified corporate outcomes or causal estimates.



## Data source and credits

Source: New York City Taxi and Limousine Commission (NYC TLC), High Volume For-Hire Vehicle (HVFHV) Trip Records, January–March 2024.

- [Official dataset and data dictionaries](https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page)
- [January 2024 Parquet](https://d37ci6vzurychx.cloudfront.net/trip-data/fhvhv_tripdata_2024-01.parquet)
- [February 2024 Parquet](https://d37ci6vzurychx.cloudfront.net/trip-data/fhvhv_tripdata_2024-02.parquet)
- [March 2024 Parquet](https://d37ci6vzurychx.cloudfront.net/trip-data/fhvhv_tripdata_2024-03.parquet)
- [NYC website terms of use](https://www.nyc.gov/home/terms-of-use.page)

Credit to NYC TLC for publishing the records submitted by transportation providers. TLC does not guarantee the accuracy or completeness of submitted records. This independent project publishes derived aggregate reporting outputs rather than redistributing raw trip records. See [data usage and limitations](docs/data-usage.md).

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
| Tableau — five dashboards | [Open Tableau workbook](https://public.tableau.com/app/profile/anjali.manju.gowda/viz/EnterpriseMobilityBusinessDecisionIntelligence/ExecutivePerformance#1) · [Dashboard guide](docs/tableau-dashboard.md) | Published and verified in the public viewer |
| Excel management workbook | [Reporting artifact](https://github.com/anjalig90/enterprise-mobility-decision-intelligence/actions/runs/47462720751/artifacts/15907067798) | Published; structural checks passed |
| Executive PowerPoint | [Reporting artifact](https://github.com/anjalig90/enterprise-mobility-decision-intelligence/actions/runs/47462720751/artifacts/15907067798) | Published; structural checks passed |

### Tableau Public dashboards

| Tableau Public dashboard | Coverage | Screenshot |
|---|---|---|
| [Executive Performance](https://public.tableau.com/app/profile/anjali.manju.gowda/viz/EnterpriseMobilityBusinessDecisionIntelligence/ExecutivePerformance#1) | Historical daily trips, full-quarter KPIs, provider and service-date filters | [Screenshot](docs/tableau-screenshots/executive-performance.jpg) |
| [Financial Analytics & FP&A](https://public.tableau.com/app/profile/anjali.manju.gowda/viz/EnterpriseMobilityBusinessDecisionIntelligence/FinancialAnalyticsFPA?showOnboarding=true) | Historical base fares and driver payments, weighted fare, and illustrative budget context | [Screenshot](docs/tableau-screenshots/financial-analytics.jpg) |
| [Demand Forecasting](https://public.tableau.com/app/profile/anjali.manju.gowda/viz/EnterpriseMobilityBusinessDecisionIntelligence/DemandForecasting?showOnboarding=true) | Observed holdout demand and three retrospective baseline predictions | [Screenshot](docs/tableau-screenshots/demand-forecasting.jpg) |
| [Pricing & Decision Support](https://public.tableau.com/app/profile/anjali.manju.gowda/viz/EnterpriseMobilityBusinessDecisionIntelligence/PricingDecisionSupport?showOnboarding=true) | Hypothetical price grid, modeled operating result, modeled trips, and demand constraint | [Screenshot](docs/tableau-screenshots/pricing-decision-support.jpg) |
| [Data Quality & Governance](https://public.tableau.com/app/profile/anjali.manju.gowda/viz/EnterpriseMobilityBusinessDecisionIntelligence/DataQualityGovernance?showOnboarding=true) | Historical completeness checks, source-month alignment check, and provider filter | [Screenshot](docs/tableau-screenshots/data-quality-governance.jpg) |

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

![Executive dashboard](docs/screenshots/01-executive.png)

[Explore all ten dashboard screenshots](docs/screenshots) · [Live Streamlit dashboard](https://enterprise-mobility-decision-intelligence.streamlit.app/) · [Tableau Public portfolio](https://public.tableau.com/app/profile/anjali.manju.gowda/vizzes)

[Tableau screenshot gallery](docs/tableau-screenshots) · [Tableau workbook and validation notes](docs/tableau-dashboard.md)

## Download executive reports
- [Excel workbook](deliverables/management.xlsx)
- [PowerPoint presentation](deliverables/executive.pptx)
- [Rendered Office previews](docs/report-previews)

Streamlit screenshots were captured locally. Tableau screenshots were refreshed from the published views and visually inspected. Excel and PowerPoint were subsequently corrected and republished; the existing Office previews show the earlier versions. See [final release verification](docs/validation/final-review.md).
