# Architecture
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
