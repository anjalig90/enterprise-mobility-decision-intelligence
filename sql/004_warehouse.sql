CREATE SCHEMA IF NOT EXISTS warehouse;
CREATE TABLE IF NOT EXISTS warehouse.dim_date (
 date_key date PRIMARY KEY, calendar_year integer NOT NULL, calendar_month integer NOT NULL,
 iso_weekday integer NOT NULL
);
INSERT INTO warehouse.dim_date
SELECT d::date,extract(year from d)::int,extract(month from d)::int,extract(isodow from d)::int
FROM generate_series('2024-01-01'::timestamp,'2025-12-31'::timestamp,interval '1 day') d
ON CONFLICT DO NOTHING;
CREATE OR REPLACE VIEW warehouse.dim_provider AS SELECT license_code AS provider_key FROM mobility.provider;
CREATE OR REPLACE VIEW warehouse.dim_zone AS SELECT zone_id AS zone_key FROM mobility.zone;
CREATE OR REPLACE VIEW warehouse.fact_trip AS
SELECT batch_id,source_row,provider_code AS provider_key,pickup_zone AS pickup_zone_key,
dropoff_zone AS dropoff_zone_key,pickup_at::date AS date_key,pickup_at,miles,base_fare,driver_pay,
CASE WHEN pickup_at>=requested_at THEN extract(epoch from pickup_at-requested_at)/60 END AS wait_minutes,
CASE WHEN dropoff_at>=pickup_at THEN extract(epoch from dropoff_at-pickup_at)/60 END AS duration_minutes
FROM mobility.trip;
CREATE MATERIALIZED VIEW IF NOT EXISTS warehouse.daily_zone AS
SELECT date_key,provider_key,pickup_zone_key,count(*) AS trips,sum(base_fare) AS gross_base_fare,
sum(driver_pay) AS driver_pay,sum(wait_minutes) AS wait_minutes_sum,count(wait_minutes) AS wait_count
FROM warehouse.fact_trip GROUP BY 1,2,3 WITH NO DATA;
CREATE INDEX IF NOT EXISTS daily_zone_date_idx ON warehouse.daily_zone(date_key);
