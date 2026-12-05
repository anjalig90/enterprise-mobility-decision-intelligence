-- 41. Passenger fare distribution by Provider
SELECT provider_key AS segment,count(base_fare) AS valid_count,avg(base_fare) AS mean_value,percentile_cont(0.5) WITHIN GROUP (ORDER BY base_fare) AS median_value,percentile_cont(0.9) WITHIN GROUP (ORDER BY base_fare) AS p90 FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 42. Passenger fare completeness and variability by Provider
SELECT provider_key AS segment,count(*) AS trips,count(*)-count(base_fare) AS missing_values,stddev_samp(base_fare) AS sample_sd,min(base_fare) AS minimum,max(base_fare) AS maximum FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 43. Passenger fare distribution by Pickup zone
SELECT pickup_zone_key AS segment,count(base_fare) AS valid_count,avg(base_fare) AS mean_value,percentile_cont(0.5) WITHIN GROUP (ORDER BY base_fare) AS median_value,percentile_cont(0.9) WITHIN GROUP (ORDER BY base_fare) AS p90 FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 44. Passenger fare completeness and variability by Pickup zone
SELECT pickup_zone_key AS segment,count(*) AS trips,count(*)-count(base_fare) AS missing_values,stddev_samp(base_fare) AS sample_sd,min(base_fare) AS minimum,max(base_fare) AS maximum FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 45. Passenger fare distribution by Dropoff zone
SELECT dropoff_zone_key AS segment,count(base_fare) AS valid_count,avg(base_fare) AS mean_value,percentile_cont(0.5) WITHIN GROUP (ORDER BY base_fare) AS median_value,percentile_cont(0.9) WITHIN GROUP (ORDER BY base_fare) AS p90 FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 46. Passenger fare completeness and variability by Dropoff zone
SELECT dropoff_zone_key AS segment,count(*) AS trips,count(*)-count(base_fare) AS missing_values,stddev_samp(base_fare) AS sample_sd,min(base_fare) AS minimum,max(base_fare) AS maximum FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 47. Passenger fare distribution by Service date
SELECT date_key AS segment,count(base_fare) AS valid_count,avg(base_fare) AS mean_value,percentile_cont(0.5) WITHIN GROUP (ORDER BY base_fare) AS median_value,percentile_cont(0.9) WITHIN GROUP (ORDER BY base_fare) AS p90 FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 48. Passenger fare completeness and variability by Service date
SELECT date_key AS segment,count(*) AS trips,count(*)-count(base_fare) AS missing_values,stddev_samp(base_fare) AS sample_sd,min(base_fare) AS minimum,max(base_fare) AS maximum FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 49. Passenger fare distribution by Pickup hour
SELECT extract(hour from pickup_at) AS segment,count(base_fare) AS valid_count,avg(base_fare) AS mean_value,percentile_cont(0.5) WITHIN GROUP (ORDER BY base_fare) AS median_value,percentile_cont(0.9) WITHIN GROUP (ORDER BY base_fare) AS p90 FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 50. Passenger fare completeness and variability by Pickup hour
SELECT extract(hour from pickup_at) AS segment,count(*) AS trips,count(*)-count(base_fare) AS missing_values,stddev_samp(base_fare) AS sample_sd,min(base_fare) AS minimum,max(base_fare) AS maximum FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 51. Driver payment distribution by Provider
SELECT provider_key AS segment,count(driver_pay) AS valid_count,avg(driver_pay) AS mean_value,percentile_cont(0.5) WITHIN GROUP (ORDER BY driver_pay) AS median_value,percentile_cont(0.9) WITHIN GROUP (ORDER BY driver_pay) AS p90 FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 52. Driver payment completeness and variability by Provider
SELECT provider_key AS segment,count(*) AS trips,count(*)-count(driver_pay) AS missing_values,stddev_samp(driver_pay) AS sample_sd,min(driver_pay) AS minimum,max(driver_pay) AS maximum FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 53. Driver payment distribution by Pickup zone
SELECT pickup_zone_key AS segment,count(driver_pay) AS valid_count,avg(driver_pay) AS mean_value,percentile_cont(0.5) WITHIN GROUP (ORDER BY driver_pay) AS median_value,percentile_cont(0.9) WITHIN GROUP (ORDER BY driver_pay) AS p90 FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 54. Driver payment completeness and variability by Pickup zone
SELECT pickup_zone_key AS segment,count(*) AS trips,count(*)-count(driver_pay) AS missing_values,stddev_samp(driver_pay) AS sample_sd,min(driver_pay) AS minimum,max(driver_pay) AS maximum FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 55. Driver payment distribution by Dropoff zone
SELECT dropoff_zone_key AS segment,count(driver_pay) AS valid_count,avg(driver_pay) AS mean_value,percentile_cont(0.5) WITHIN GROUP (ORDER BY driver_pay) AS median_value,percentile_cont(0.9) WITHIN GROUP (ORDER BY driver_pay) AS p90 FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 56. Driver payment completeness and variability by Dropoff zone
SELECT dropoff_zone_key AS segment,count(*) AS trips,count(*)-count(driver_pay) AS missing_values,stddev_samp(driver_pay) AS sample_sd,min(driver_pay) AS minimum,max(driver_pay) AS maximum FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 57. Driver payment distribution by Service date
SELECT date_key AS segment,count(driver_pay) AS valid_count,avg(driver_pay) AS mean_value,percentile_cont(0.5) WITHIN GROUP (ORDER BY driver_pay) AS median_value,percentile_cont(0.9) WITHIN GROUP (ORDER BY driver_pay) AS p90 FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 58. Driver payment completeness and variability by Service date
SELECT date_key AS segment,count(*) AS trips,count(*)-count(driver_pay) AS missing_values,stddev_samp(driver_pay) AS sample_sd,min(driver_pay) AS minimum,max(driver_pay) AS maximum FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 59. Driver payment distribution by Pickup hour
SELECT extract(hour from pickup_at) AS segment,count(driver_pay) AS valid_count,avg(driver_pay) AS mean_value,percentile_cont(0.5) WITHIN GROUP (ORDER BY driver_pay) AS median_value,percentile_cont(0.9) WITHIN GROUP (ORDER BY driver_pay) AS p90 FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 60. Driver payment completeness and variability by Pickup hour
SELECT extract(hour from pickup_at) AS segment,count(*) AS trips,count(*)-count(driver_pay) AS missing_values,stddev_samp(driver_pay) AS sample_sd,min(driver_pay) AS minimum,max(driver_pay) AS maximum FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 61. Trip distance distribution by Provider
SELECT provider_key AS segment,count(miles) AS valid_count,avg(miles) AS mean_value,percentile_cont(0.5) WITHIN GROUP (ORDER BY miles) AS median_value,percentile_cont(0.9) WITHIN GROUP (ORDER BY miles) AS p90 FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 62. Trip distance completeness and variability by Provider
SELECT provider_key AS segment,count(*) AS trips,count(*)-count(miles) AS missing_values,stddev_samp(miles) AS sample_sd,min(miles) AS minimum,max(miles) AS maximum FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 63. Trip distance distribution by Pickup zone
SELECT pickup_zone_key AS segment,count(miles) AS valid_count,avg(miles) AS mean_value,percentile_cont(0.5) WITHIN GROUP (ORDER BY miles) AS median_value,percentile_cont(0.9) WITHIN GROUP (ORDER BY miles) AS p90 FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 64. Trip distance completeness and variability by Pickup zone
SELECT pickup_zone_key AS segment,count(*) AS trips,count(*)-count(miles) AS missing_values,stddev_samp(miles) AS sample_sd,min(miles) AS minimum,max(miles) AS maximum FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 65. Trip distance distribution by Dropoff zone
SELECT dropoff_zone_key AS segment,count(miles) AS valid_count,avg(miles) AS mean_value,percentile_cont(0.5) WITHIN GROUP (ORDER BY miles) AS median_value,percentile_cont(0.9) WITHIN GROUP (ORDER BY miles) AS p90 FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 66. Trip distance completeness and variability by Dropoff zone
SELECT dropoff_zone_key AS segment,count(*) AS trips,count(*)-count(miles) AS missing_values,stddev_samp(miles) AS sample_sd,min(miles) AS minimum,max(miles) AS maximum FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 67. Trip distance distribution by Service date
SELECT date_key AS segment,count(miles) AS valid_count,avg(miles) AS mean_value,percentile_cont(0.5) WITHIN GROUP (ORDER BY miles) AS median_value,percentile_cont(0.9) WITHIN GROUP (ORDER BY miles) AS p90 FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 68. Trip distance completeness and variability by Service date
SELECT date_key AS segment,count(*) AS trips,count(*)-count(miles) AS missing_values,stddev_samp(miles) AS sample_sd,min(miles) AS minimum,max(miles) AS maximum FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 69. Trip distance distribution by Pickup hour
SELECT extract(hour from pickup_at) AS segment,count(miles) AS valid_count,avg(miles) AS mean_value,percentile_cont(0.5) WITHIN GROUP (ORDER BY miles) AS median_value,percentile_cont(0.9) WITHIN GROUP (ORDER BY miles) AS p90 FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 70. Trip distance completeness and variability by Pickup hour
SELECT extract(hour from pickup_at) AS segment,count(*) AS trips,count(*)-count(miles) AS missing_values,stddev_samp(miles) AS sample_sd,min(miles) AS minimum,max(miles) AS maximum FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 71. Valid wait distribution by Provider
SELECT provider_key AS segment,count(wait_minutes) AS valid_count,avg(wait_minutes) AS mean_value,percentile_cont(0.5) WITHIN GROUP (ORDER BY wait_minutes) AS median_value,percentile_cont(0.9) WITHIN GROUP (ORDER BY wait_minutes) AS p90 FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 72. Valid wait completeness and variability by Provider
SELECT provider_key AS segment,count(*) AS trips,count(*)-count(wait_minutes) AS missing_values,stddev_samp(wait_minutes) AS sample_sd,min(wait_minutes) AS minimum,max(wait_minutes) AS maximum FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 73. Valid wait distribution by Pickup zone
SELECT pickup_zone_key AS segment,count(wait_minutes) AS valid_count,avg(wait_minutes) AS mean_value,percentile_cont(0.5) WITHIN GROUP (ORDER BY wait_minutes) AS median_value,percentile_cont(0.9) WITHIN GROUP (ORDER BY wait_minutes) AS p90 FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 74. Valid wait completeness and variability by Pickup zone
SELECT pickup_zone_key AS segment,count(*) AS trips,count(*)-count(wait_minutes) AS missing_values,stddev_samp(wait_minutes) AS sample_sd,min(wait_minutes) AS minimum,max(wait_minutes) AS maximum FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 75. Valid wait distribution by Dropoff zone
SELECT dropoff_zone_key AS segment,count(wait_minutes) AS valid_count,avg(wait_minutes) AS mean_value,percentile_cont(0.5) WITHIN GROUP (ORDER BY wait_minutes) AS median_value,percentile_cont(0.9) WITHIN GROUP (ORDER BY wait_minutes) AS p90 FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 76. Valid wait completeness and variability by Dropoff zone
SELECT dropoff_zone_key AS segment,count(*) AS trips,count(*)-count(wait_minutes) AS missing_values,stddev_samp(wait_minutes) AS sample_sd,min(wait_minutes) AS minimum,max(wait_minutes) AS maximum FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 77. Valid wait distribution by Service date
SELECT date_key AS segment,count(wait_minutes) AS valid_count,avg(wait_minutes) AS mean_value,percentile_cont(0.5) WITHIN GROUP (ORDER BY wait_minutes) AS median_value,percentile_cont(0.9) WITHIN GROUP (ORDER BY wait_minutes) AS p90 FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 78. Valid wait completeness and variability by Service date
SELECT date_key AS segment,count(*) AS trips,count(*)-count(wait_minutes) AS missing_values,stddev_samp(wait_minutes) AS sample_sd,min(wait_minutes) AS minimum,max(wait_minutes) AS maximum FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 79. Valid wait distribution by Pickup hour
SELECT extract(hour from pickup_at) AS segment,count(wait_minutes) AS valid_count,avg(wait_minutes) AS mean_value,percentile_cont(0.5) WITHIN GROUP (ORDER BY wait_minutes) AS median_value,percentile_cont(0.9) WITHIN GROUP (ORDER BY wait_minutes) AS p90 FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 80. Valid wait completeness and variability by Pickup hour
SELECT extract(hour from pickup_at) AS segment,count(*) AS trips,count(*)-count(wait_minutes) AS missing_values,stddev_samp(wait_minutes) AS sample_sd,min(wait_minutes) AS minimum,max(wait_minutes) AS maximum FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 81. Valid duration distribution by Provider
SELECT provider_key AS segment,count(duration_minutes) AS valid_count,avg(duration_minutes) AS mean_value,percentile_cont(0.5) WITHIN GROUP (ORDER BY duration_minutes) AS median_value,percentile_cont(0.9) WITHIN GROUP (ORDER BY duration_minutes) AS p90 FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 82. Valid duration completeness and variability by Provider
SELECT provider_key AS segment,count(*) AS trips,count(*)-count(duration_minutes) AS missing_values,stddev_samp(duration_minutes) AS sample_sd,min(duration_minutes) AS minimum,max(duration_minutes) AS maximum FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 83. Valid duration distribution by Pickup zone
SELECT pickup_zone_key AS segment,count(duration_minutes) AS valid_count,avg(duration_minutes) AS mean_value,percentile_cont(0.5) WITHIN GROUP (ORDER BY duration_minutes) AS median_value,percentile_cont(0.9) WITHIN GROUP (ORDER BY duration_minutes) AS p90 FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 84. Valid duration completeness and variability by Pickup zone
SELECT pickup_zone_key AS segment,count(*) AS trips,count(*)-count(duration_minutes) AS missing_values,stddev_samp(duration_minutes) AS sample_sd,min(duration_minutes) AS minimum,max(duration_minutes) AS maximum FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 85. Valid duration distribution by Dropoff zone
SELECT dropoff_zone_key AS segment,count(duration_minutes) AS valid_count,avg(duration_minutes) AS mean_value,percentile_cont(0.5) WITHIN GROUP (ORDER BY duration_minutes) AS median_value,percentile_cont(0.9) WITHIN GROUP (ORDER BY duration_minutes) AS p90 FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 86. Valid duration completeness and variability by Dropoff zone
SELECT dropoff_zone_key AS segment,count(*) AS trips,count(*)-count(duration_minutes) AS missing_values,stddev_samp(duration_minutes) AS sample_sd,min(duration_minutes) AS minimum,max(duration_minutes) AS maximum FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 87. Valid duration distribution by Service date
SELECT date_key AS segment,count(duration_minutes) AS valid_count,avg(duration_minutes) AS mean_value,percentile_cont(0.5) WITHIN GROUP (ORDER BY duration_minutes) AS median_value,percentile_cont(0.9) WITHIN GROUP (ORDER BY duration_minutes) AS p90 FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 88. Valid duration completeness and variability by Service date
SELECT date_key AS segment,count(*) AS trips,count(*)-count(duration_minutes) AS missing_values,stddev_samp(duration_minutes) AS sample_sd,min(duration_minutes) AS minimum,max(duration_minutes) AS maximum FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 89. Valid duration distribution by Pickup hour
SELECT extract(hour from pickup_at) AS segment,count(duration_minutes) AS valid_count,avg(duration_minutes) AS mean_value,percentile_cont(0.5) WITHIN GROUP (ORDER BY duration_minutes) AS median_value,percentile_cont(0.9) WITHIN GROUP (ORDER BY duration_minutes) AS p90 FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 90. Valid duration completeness and variability by Pickup hour
SELECT extract(hour from pickup_at) AS segment,count(*) AS trips,count(*)-count(duration_minutes) AS missing_values,stddev_samp(duration_minutes) AS sample_sd,min(duration_minutes) AS minimum,max(duration_minutes) AS maximum FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;