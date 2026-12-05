CREATE TABLE IF NOT EXISTS mobility.schema_version(version integer PRIMARY KEY, applied_at timestamptz DEFAULT now());
CREATE TABLE IF NOT EXISTS mobility.refresh_audit(id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY, refreshed_at timestamptz DEFAULT now(), aggregate_rows bigint NOT NULL);
CREATE OR REPLACE FUNCTION mobility.safe_ratio(n numeric,d numeric) RETURNS numeric LANGUAGE sql IMMUTABLE STRICT AS $$ SELECT n/nullif(d,0) $$;
CREATE OR REPLACE PROCEDURE warehouse.refresh_reporting() LANGUAGE plpgsql AS $$
BEGIN
 REFRESH MATERIALIZED VIEW warehouse.daily_zone;
 INSERT INTO mobility.refresh_audit(aggregate_rows) SELECT count(*) FROM warehouse.daily_zone;
END $$;
CREATE OR REPLACE FUNCTION mobility.validate_batch_update() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
 IF NEW.source_sha256 IS DISTINCT FROM OLD.source_sha256 OR NEW.source_month IS DISTINCT FROM OLD.source_month THEN
 RAISE EXCEPTION 'Source provenance is immutable';
 END IF;
 RETURN NEW;
END $$;
DROP TRIGGER IF EXISTS protect_provenance ON mobility.ingestion_batch;
CREATE TRIGGER protect_provenance BEFORE UPDATE ON mobility.ingestion_batch FOR EACH ROW EXECUTE FUNCTION mobility.validate_batch_update();
INSERT INTO mobility.schema_version(version) VALUES(7) ON CONFLICT DO NOTHING;
CREATE OR REPLACE VIEW mobility.index_monitor AS SELECT schemaname,relname,indexrelname,idx_scan,pg_relation_size(indexrelid) AS bytes FROM pg_stat_user_indexes WHERE schemaname IN ('mobility','warehouse');
