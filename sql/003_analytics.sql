CREATE OR REPLACE VIEW mobility.provider_performance AS
SELECT provider_code,count(*) AS recorded_trips,sum(base_fare) AS gross_base_fare,
sum(driver_pay) AS driver_pay, sum(base_fare)-sum(driver_pay) AS fare_less_driver_pay,
avg(miles) AS avg_miles,
avg(extract(epoch from pickup_at-requested_at)/60) FILTER(WHERE pickup_at>=requested_at) AS avg_wait_minutes
FROM mobility.trip GROUP BY provider_code;
CREATE OR REPLACE VIEW mobility.quality_summary AS
SELECT count(*) AS rows_loaded,
count(*) FILTER(WHERE pickup_at IS NULL) AS missing_pickup,
count(*) FILTER(WHERE dropoff_at<pickup_at) AS reversed_trip,
count(*) FILTER(WHERE pickup_at<requested_at) AS reversed_wait,
count(*) FILTER(WHERE miles<=0) AS nonpositive_distance,
count(*) FILTER(WHERE base_fare<0) AS negative_fare,
count(*) FILTER(WHERE base_fare IS NULL) AS missing_fare
FROM mobility.trip;
