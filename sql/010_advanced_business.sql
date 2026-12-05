-- 11. Financial: Average fare and driver pay per trip
SELECT provider_key,avg(base_fare),avg(driver_pay) FROM warehouse.fact_trip GROUP BY 1;

-- 12. Financial: Fare less driver pay by date
SELECT date_key,sum(base_fare)-sum(driver_pay) AS fare_less_pay FROM warehouse.fact_trip GROUP BY 1;

-- 13. Financial: Driver payment share of base fares
SELECT provider_key,mobility.safe_ratio(sum(driver_pay),sum(base_fare)) AS payment_share FROM warehouse.fact_trip GROUP BY 1;

-- 14. Financial: Fare concentration by zone
WITH z AS (SELECT pickup_zone_key,sum(base_fare) fare FROM warehouse.fact_trip GROUP BY 1) SELECT *,mobility.safe_ratio(fare,sum(fare) OVER()) AS share FROM z;

-- 15. Financial: Daily cumulative fares
WITH d AS (SELECT date_key,sum(base_fare) fare FROM warehouse.fact_trip GROUP BY 1) SELECT *,sum(fare) OVER(ORDER BY date_key) cumulative_fare FROM d;

-- 16. Financial: Negative fare exposure
SELECT provider_key,count(*) AS adjustments,sum(base_fare) AS negative_fares FROM warehouse.fact_trip WHERE base_fare<0 GROUP BY 1;

-- 17. Pricing: Fare distribution percentiles
SELECT provider_key,percentile_cont(ARRAY[0.1,0.5,0.9]) WITHIN GROUP(ORDER BY base_fare) AS fare_percentiles FROM warehouse.fact_trip GROUP BY 1;

-- 18. Pricing: Distance band pricing
SELECT CASE WHEN miles<2 THEN 'short' WHEN miles<10 THEN 'medium' ELSE 'long' END AS distance_band,provider_key,count(*) trips,avg(base_fare) mean_fare FROM warehouse.fact_trip WHERE miles>0 GROUP BY 1,2;

-- 19. Pricing: Fare per recorded trip minute
SELECT provider_key,mobility.safe_ratio(sum(base_fare),sum(duration_minutes)) AS fare_per_minute FROM warehouse.fact_trip WHERE duration_minutes>0 AND base_fare IS NOT NULL GROUP BY 1;

-- 20. Pricing: Distance fare association
SELECT provider_key,corr(miles::double precision,base_fare::double precision) AS correlation FROM warehouse.fact_trip GROUP BY 1;

-- 21. Pricing: Fare dispersion by provider
SELECT provider_key,stddev_samp(base_fare) AS fare_sd FROM warehouse.fact_trip GROUP BY 1;

-- 22. Pricing: High fare observations
WITH p AS (SELECT percentile_cont(0.99) WITHIN GROUP(ORDER BY base_fare) AS cutoff FROM warehouse.fact_trip) SELECT provider_key,count(*) FROM warehouse.fact_trip CROSS JOIN p WHERE base_fare>cutoff GROUP BY 1;

-- 23. Operations: Valid wait SLA proxy
SELECT provider_key,count(*) FILTER(WHERE wait_minutes<=10) AS within_10,count(wait_minutes) AS eligible FROM warehouse.fact_trip GROUP BY 1;

-- 24. Operations: Recorded trip hours
SELECT provider_key,sum(duration_minutes)/60 AS recorded_trip_hours FROM warehouse.fact_trip GROUP BY 1;

-- 25. Operations: Trips per recorded trip hour
SELECT provider_key,mobility.safe_ratio(count(duration_minutes)::numeric,sum(duration_minutes)/60) AS trips_per_trip_hour FROM warehouse.fact_trip WHERE duration_minutes>0 GROUP BY 1;

-- 26. Operations: Peak zone hour demand
SELECT pickup_zone_key,extract(hour from pickup_at) AS pickup_hour,count(*) trips FROM warehouse.fact_trip GROUP BY 1,2 ORDER BY trips DESC LIMIT 30;

-- 27. Operations: Wait variation by weekday
SELECT d.iso_weekday,stddev_samp(f.wait_minutes) AS wait_sd FROM warehouse.fact_trip f JOIN warehouse.dim_date d USING(date_key) GROUP BY 1;

-- 28. Operations: Slow service zones
SELECT pickup_zone_key,count(wait_minutes) valid_trips,avg(wait_minutes) mean_wait FROM warehouse.fact_trip GROUP BY 1 HAVING count(wait_minutes)>=100 ORDER BY mean_wait DESC LIMIT 20;

-- 29. Geography: Within-zone trips
SELECT provider_key,count(*) FILTER(WHERE pickup_zone_key=dropoff_zone_key) same_zone,count(*) FILTER(WHERE pickup_zone_key IS NOT NULL AND dropoff_zone_key IS NOT NULL) known_zones FROM warehouse.fact_trip GROUP BY 1;

-- 30. Geography: Zone net trip flow
WITH p AS (SELECT pickup_zone_key z,count(*) n FROM warehouse.fact_trip GROUP BY 1),d AS (SELECT dropoff_zone_key z,count(*) n FROM warehouse.fact_trip GROUP BY 1) SELECT coalesce(p.z,d.z) zone_key,coalesce(d.n,0)-coalesce(p.n,0) net_arrivals FROM p FULL JOIN d USING(z);

-- 31. Geography: Route fare comparison
SELECT pickup_zone_key,dropoff_zone_key,provider_key,count(*) trips,avg(base_fare) mean_fare FROM warehouse.fact_trip GROUP BY 1,2,3 HAVING count(*)>=100;

-- 32. Geography: Top destinations per origin
WITH a AS (SELECT pickup_zone_key,dropoff_zone_key,count(*) trips FROM warehouse.fact_trip GROUP BY 1,2),b AS (SELECT *,row_number() OVER(PARTITION BY pickup_zone_key ORDER BY trips DESC,dropoff_zone_key) rn FROM a) SELECT * FROM b WHERE rn<=3;

-- 33. Quality: Date dimension unmatched
SELECT count(*) AS unmatched FROM warehouse.fact_trip f LEFT JOIN warehouse.dim_date d USING(date_key) WHERE d.date_key IS NULL;

-- 34. Quality: Missing provider references
SELECT count(*) AS unmatched FROM warehouse.fact_trip f LEFT JOIN warehouse.dim_provider p USING(provider_key) WHERE p.provider_key IS NULL;

-- 35. Quality: Fare completeness by provider
SELECT provider_key,count(*) total,count(base_fare) known_fare FROM warehouse.fact_trip GROUP BY 1;

-- 36. Quality: Repeated source keys
SELECT batch_id,source_row,count(*) FROM warehouse.fact_trip GROUP BY 1,2 HAVING count(*)>1;

-- 37. Executive: Provider and overall rollup
SELECT provider_key,grouping(provider_key) AS is_total,count(*) trips,sum(base_fare) fare FROM warehouse.fact_trip GROUP BY ROLLUP(provider_key);

-- 38. Executive: Daily weighted waiting time
SELECT date_key,mobility.safe_ratio(sum(wait_minutes_sum),sum(wait_count)) AS weighted_wait FROM warehouse.daily_zone GROUP BY 1;

-- 39. Executive: Daily provider fare share
WITH a AS (SELECT date_key,provider_key,sum(gross_base_fare) fare FROM warehouse.daily_zone GROUP BY 1,2) SELECT *,mobility.safe_ratio(fare,sum(fare) OVER(PARTITION BY date_key)) AS daily_share FROM a;

-- 40. Executive: Illustrative 10 percent wait reduction
SELECT provider_key,avg(wait_minutes) baseline_wait,avg(wait_minutes)*0.9 AS modeled_wait FROM warehouse.fact_trip GROUP BY 1;
