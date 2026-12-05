-- Compare identical selective provider/hour query before and after covering index.
DROP INDEX IF EXISTS mobility.trip_benchmark_cover;
ANALYZE mobility.trip;
EXPLAIN (ANALYZE, BUFFERS) SELECT sum(base_fare) FROM mobility.trip WHERE provider_code='HV0003' AND pickup_at >= '2024-01-01 12:00' AND pickup_at < '2024-01-01 13:00';
CREATE INDEX trip_benchmark_cover ON mobility.trip(provider_code,pickup_at) INCLUDE(base_fare);
VACUUM ANALYZE mobility.trip;
EXPLAIN (ANALYZE, BUFFERS) SELECT sum(base_fare) FROM mobility.trip WHERE provider_code='HV0003' AND pickup_at >= '2024-01-01 12:00' AND pickup_at < '2024-01-01 13:00';
SELECT * FROM mobility.index_monitor ORDER BY bytes DESC;
