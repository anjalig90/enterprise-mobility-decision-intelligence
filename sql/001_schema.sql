CREATE SCHEMA IF NOT EXISTS mobility;
CREATE TABLE IF NOT EXISTS mobility.provider (
 license_code text PRIMARY KEY
);
CREATE TABLE IF NOT EXISTS mobility.zone (
 zone_id integer PRIMARY KEY
);
CREATE TABLE IF NOT EXISTS mobility.ingestion_batch (
 batch_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 source_month date NOT NULL,
 source_sha256 text NOT NULL UNIQUE,
 loaded_at timestamptz NOT NULL DEFAULT now(),
 CHECK (length(source_sha256)=64)
);
CREATE TABLE IF NOT EXISTS mobility.trip (
 batch_id bigint NOT NULL REFERENCES mobility.ingestion_batch,
 source_row bigint NOT NULL CHECK (source_row >= 0),
 provider_code text REFERENCES mobility.provider,
 pickup_zone integer REFERENCES mobility.zone,
 dropoff_zone integer REFERENCES mobility.zone,
 requested_at timestamp,
 pickup_at timestamp,
 dropoff_at timestamp,
 miles numeric,
 base_fare numeric,
 driver_pay numeric,
 PRIMARY KEY(batch_id,source_row)
);
CREATE INDEX IF NOT EXISTS trip_pickup_idx ON mobility.trip(pickup_at);
CREATE INDEX IF NOT EXISTS trip_provider_pickup_idx ON mobility.trip(provider_code,pickup_at);
CREATE OR REPLACE VIEW mobility.daily_performance AS
SELECT pickup_at::date AS service_date, provider_code,
 count(*) AS recorded_trips, sum(base_fare) AS gross_base_fare,
 sum(driver_pay) AS driver_pay,
 avg(EXTRACT(epoch FROM pickup_at-requested_at)/60) FILTER (WHERE pickup_at>=requested_at) AS mean_wait_minutes
FROM mobility.trip WHERE pickup_at IS NOT NULL GROUP BY 1,2;
