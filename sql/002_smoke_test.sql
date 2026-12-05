BEGIN;
INSERT INTO mobility.provider VALUES ('TEST');
INSERT INTO mobility.ingestion_batch(source_month,source_sha256) VALUES ('2024-01-01',repeat('a',64));
INSERT INTO mobility.trip(batch_id,source_row,provider_code,pickup_at,requested_at,base_fare,driver_pay)
SELECT batch_id,0,'TEST','2024-01-01 12:05','2024-01-01 12:00',25,17 FROM mobility.ingestion_batch WHERE source_sha256=repeat('a',64);
DO $$ BEGIN
IF NOT EXISTS (SELECT 1 FROM mobility.daily_performance WHERE provider_code='TEST' AND recorded_trips=1 AND gross_base_fare=25 AND mean_wait_minutes=5) THEN RAISE EXCEPTION 'KPI mismatch'; END IF;
BEGIN
INSERT INTO mobility.trip(batch_id,source_row) SELECT batch_id,0 FROM mobility.ingestion_batch WHERE source_sha256=repeat('a',64);
RAISE EXCEPTION 'Duplicate accepted';
EXCEPTION WHEN unique_violation THEN NULL;
END;
END $$;
ROLLBACK;
