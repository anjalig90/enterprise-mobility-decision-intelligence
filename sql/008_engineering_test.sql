CALL warehouse.refresh_reporting();
DO $$ BEGIN
 IF mobility.safe_ratio(10,2)<>5 OR mobility.safe_ratio(10,0) IS NOT NULL THEN RAISE EXCEPTION 'Ratio test failed'; END IF;
 IF NOT EXISTS(SELECT 1 FROM mobility.refresh_audit) THEN RAISE EXCEPTION 'Refresh audit missing'; END IF;
 BEGIN
 UPDATE mobility.ingestion_batch SET source_month=source_month+1;
 RAISE EXCEPTION 'Provenance update accepted';
 EXCEPTION WHEN raise_exception THEN
 IF SQLERRM <> 'Source provenance is immutable' THEN RAISE; END IF;
 END;
END $$;
