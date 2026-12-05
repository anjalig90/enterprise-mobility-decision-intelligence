REFRESH MATERIALIZED VIEW warehouse.daily_zone;
DO $$ BEGIN
IF (SELECT count(*) FROM warehouse.fact_trip) <> (SELECT count(*) FROM mobility.trip) THEN RAISE EXCEPTION 'Fact count mismatch'; END IF;
IF (SELECT coalesce(sum(trips),0) FROM warehouse.daily_zone) <> (SELECT count(*) FROM mobility.trip) THEN RAISE EXCEPTION 'Aggregate count mismatch'; END IF;
IF (SELECT sum(gross_base_fare) FROM warehouse.daily_zone) IS DISTINCT FROM (SELECT sum(base_fare) FROM mobility.trip) THEN RAISE EXCEPTION 'Fare mismatch'; END IF;
END $$;
