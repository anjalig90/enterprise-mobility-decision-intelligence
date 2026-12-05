-- 1. Daily demand and change
WITH d AS (SELECT date_key,count(*) trips FROM warehouse.fact_trip GROUP BY 1)
SELECT *,trips-lag(trips) OVER(ORDER BY date_key) AS change FROM d ORDER BY date_key;
-- 2. Provider fare and payment comparison (not corporate profit)
SELECT provider_key,count(*) trips,sum(base_fare) gross_fare,sum(driver_pay) driver_pay FROM warehouse.fact_trip GROUP BY 1;
-- 3. Peak pickup hours
SELECT extract(hour from pickup_at) AS pickup_hour,count(*) trips FROM warehouse.fact_trip GROUP BY 1 ORDER BY trips DESC;
-- 4. Zone ranking
WITH z AS (SELECT pickup_zone_key,count(*) trips FROM warehouse.fact_trip GROUP BY 1)
SELECT *,dense_rank() OVER(ORDER BY trips DESC) AS demand_rank FROM z;
-- 5. Weighted fare per mile, positive distances only
SELECT provider_key,sum(base_fare)/nullif(sum(miles),0) AS fare_per_mile FROM warehouse.fact_trip WHERE miles>0 AND base_fare IS NOT NULL GROUP BY 1;
-- 6. Wait time percentiles
SELECT provider_key,percentile_cont(0.5) WITHIN GROUP(ORDER BY wait_minutes) median_wait,
percentile_cont(0.9) WITHIN GROUP(ORDER BY wait_minutes) p90_wait FROM warehouse.fact_trip GROUP BY 1;
-- 7. Origin-destination demand
SELECT pickup_zone_key,dropoff_zone_key,count(*) trips FROM warehouse.fact_trip GROUP BY 1,2 ORDER BY trips DESC LIMIT 20;
-- 8. Rolling seven observed dates (not calendar days when dates missing)
WITH d AS (SELECT date_key,count(*) trips FROM warehouse.fact_trip GROUP BY 1)
SELECT *,avg(trips) OVER(ORDER BY date_key ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) rolling_observed_dates FROM d;
-- 9. Service duration by weekday
SELECT d.iso_weekday,avg(f.duration_minutes) avg_duration FROM warehouse.fact_trip f JOIN warehouse.dim_date d USING(date_key) GROUP BY 1;
-- 10. Missing or invalid wait observations
SELECT provider_key,count(*) total,count(*) FILTER(WHERE wait_minutes IS NULL) invalid_or_missing FROM warehouse.fact_trip GROUP BY 1;
