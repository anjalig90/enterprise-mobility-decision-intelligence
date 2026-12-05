-- 91. Association of fare and distance by provider
SELECT provider_key AS segment,regr_count(base_fare,miles) AS paired_n,corr(base_fare,miles) AS correlation,regr_slope(base_fare,miles) AS slope,regr_r2(base_fare,miles) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 92. Paired-data quality for fare and distance by provider
SELECT provider_key AS segment,count(*) AS trips,count(*) FILTER (WHERE base_fare IS NULL OR miles IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE base_fare<0 OR miles<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 93. Association of pay and distance by provider
SELECT provider_key AS segment,regr_count(driver_pay,miles) AS paired_n,corr(driver_pay,miles) AS correlation,regr_slope(driver_pay,miles) AS slope,regr_r2(driver_pay,miles) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 94. Paired-data quality for pay and distance by provider
SELECT provider_key AS segment,count(*) AS trips,count(*) FILTER (WHERE driver_pay IS NULL OR miles IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE driver_pay<0 OR miles<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 95. Association of fare and duration by provider
SELECT provider_key AS segment,regr_count(base_fare,duration_minutes) AS paired_n,corr(base_fare,duration_minutes) AS correlation,regr_slope(base_fare,duration_minutes) AS slope,regr_r2(base_fare,duration_minutes) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 96. Paired-data quality for fare and duration by provider
SELECT provider_key AS segment,count(*) AS trips,count(*) FILTER (WHERE base_fare IS NULL OR duration_minutes IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE base_fare<0 OR duration_minutes<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 97. Association of wait and duration by provider
SELECT provider_key AS segment,regr_count(wait_minutes,duration_minutes) AS paired_n,corr(wait_minutes,duration_minutes) AS correlation,regr_slope(wait_minutes,duration_minutes) AS slope,regr_r2(wait_minutes,duration_minutes) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 98. Paired-data quality for wait and duration by provider
SELECT provider_key AS segment,count(*) AS trips,count(*) FILTER (WHERE wait_minutes IS NULL OR duration_minutes IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE wait_minutes<0 OR duration_minutes<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 99. Association of fare and pay by provider
SELECT provider_key AS segment,regr_count(base_fare,driver_pay) AS paired_n,corr(base_fare,driver_pay) AS correlation,regr_slope(base_fare,driver_pay) AS slope,regr_r2(base_fare,driver_pay) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 100. Paired-data quality for fare and pay by provider
SELECT provider_key AS segment,count(*) AS trips,count(*) FILTER (WHERE base_fare IS NULL OR driver_pay IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE base_fare<0 OR driver_pay<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 101. Association of distance and duration by provider
SELECT provider_key AS segment,regr_count(miles,duration_minutes) AS paired_n,corr(miles,duration_minutes) AS correlation,regr_slope(miles,duration_minutes) AS slope,regr_r2(miles,duration_minutes) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 102. Paired-data quality for distance and duration by provider
SELECT provider_key AS segment,count(*) AS trips,count(*) FILTER (WHERE miles IS NULL OR duration_minutes IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE miles<0 OR duration_minutes<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 103. Association of fare and distance by pickup zone
SELECT pickup_zone_key AS segment,regr_count(base_fare,miles) AS paired_n,corr(base_fare,miles) AS correlation,regr_slope(base_fare,miles) AS slope,regr_r2(base_fare,miles) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 104. Paired-data quality for fare and distance by pickup zone
SELECT pickup_zone_key AS segment,count(*) AS trips,count(*) FILTER (WHERE base_fare IS NULL OR miles IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE base_fare<0 OR miles<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 105. Association of pay and distance by pickup zone
SELECT pickup_zone_key AS segment,regr_count(driver_pay,miles) AS paired_n,corr(driver_pay,miles) AS correlation,regr_slope(driver_pay,miles) AS slope,regr_r2(driver_pay,miles) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 106. Paired-data quality for pay and distance by pickup zone
SELECT pickup_zone_key AS segment,count(*) AS trips,count(*) FILTER (WHERE driver_pay IS NULL OR miles IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE driver_pay<0 OR miles<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 107. Association of fare and duration by pickup zone
SELECT pickup_zone_key AS segment,regr_count(base_fare,duration_minutes) AS paired_n,corr(base_fare,duration_minutes) AS correlation,regr_slope(base_fare,duration_minutes) AS slope,regr_r2(base_fare,duration_minutes) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 108. Paired-data quality for fare and duration by pickup zone
SELECT pickup_zone_key AS segment,count(*) AS trips,count(*) FILTER (WHERE base_fare IS NULL OR duration_minutes IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE base_fare<0 OR duration_minutes<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 109. Association of wait and duration by pickup zone
SELECT pickup_zone_key AS segment,regr_count(wait_minutes,duration_minutes) AS paired_n,corr(wait_minutes,duration_minutes) AS correlation,regr_slope(wait_minutes,duration_minutes) AS slope,regr_r2(wait_minutes,duration_minutes) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 110. Paired-data quality for wait and duration by pickup zone
SELECT pickup_zone_key AS segment,count(*) AS trips,count(*) FILTER (WHERE wait_minutes IS NULL OR duration_minutes IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE wait_minutes<0 OR duration_minutes<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 111. Association of fare and pay by pickup zone
SELECT pickup_zone_key AS segment,regr_count(base_fare,driver_pay) AS paired_n,corr(base_fare,driver_pay) AS correlation,regr_slope(base_fare,driver_pay) AS slope,regr_r2(base_fare,driver_pay) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 112. Paired-data quality for fare and pay by pickup zone
SELECT pickup_zone_key AS segment,count(*) AS trips,count(*) FILTER (WHERE base_fare IS NULL OR driver_pay IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE base_fare<0 OR driver_pay<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 113. Association of distance and duration by pickup zone
SELECT pickup_zone_key AS segment,regr_count(miles,duration_minutes) AS paired_n,corr(miles,duration_minutes) AS correlation,regr_slope(miles,duration_minutes) AS slope,regr_r2(miles,duration_minutes) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 114. Paired-data quality for distance and duration by pickup zone
SELECT pickup_zone_key AS segment,count(*) AS trips,count(*) FILTER (WHERE miles IS NULL OR duration_minutes IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE miles<0 OR duration_minutes<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 115. Association of fare and distance by dropoff zone
SELECT dropoff_zone_key AS segment,regr_count(base_fare,miles) AS paired_n,corr(base_fare,miles) AS correlation,regr_slope(base_fare,miles) AS slope,regr_r2(base_fare,miles) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 116. Paired-data quality for fare and distance by dropoff zone
SELECT dropoff_zone_key AS segment,count(*) AS trips,count(*) FILTER (WHERE base_fare IS NULL OR miles IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE base_fare<0 OR miles<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 117. Association of pay and distance by dropoff zone
SELECT dropoff_zone_key AS segment,regr_count(driver_pay,miles) AS paired_n,corr(driver_pay,miles) AS correlation,regr_slope(driver_pay,miles) AS slope,regr_r2(driver_pay,miles) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 118. Paired-data quality for pay and distance by dropoff zone
SELECT dropoff_zone_key AS segment,count(*) AS trips,count(*) FILTER (WHERE driver_pay IS NULL OR miles IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE driver_pay<0 OR miles<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 119. Association of fare and duration by dropoff zone
SELECT dropoff_zone_key AS segment,regr_count(base_fare,duration_minutes) AS paired_n,corr(base_fare,duration_minutes) AS correlation,regr_slope(base_fare,duration_minutes) AS slope,regr_r2(base_fare,duration_minutes) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 120. Paired-data quality for fare and duration by dropoff zone
SELECT dropoff_zone_key AS segment,count(*) AS trips,count(*) FILTER (WHERE base_fare IS NULL OR duration_minutes IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE base_fare<0 OR duration_minutes<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 121. Association of wait and duration by dropoff zone
SELECT dropoff_zone_key AS segment,regr_count(wait_minutes,duration_minutes) AS paired_n,corr(wait_minutes,duration_minutes) AS correlation,regr_slope(wait_minutes,duration_minutes) AS slope,regr_r2(wait_minutes,duration_minutes) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 122. Paired-data quality for wait and duration by dropoff zone
SELECT dropoff_zone_key AS segment,count(*) AS trips,count(*) FILTER (WHERE wait_minutes IS NULL OR duration_minutes IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE wait_minutes<0 OR duration_minutes<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 123. Association of fare and pay by dropoff zone
SELECT dropoff_zone_key AS segment,regr_count(base_fare,driver_pay) AS paired_n,corr(base_fare,driver_pay) AS correlation,regr_slope(base_fare,driver_pay) AS slope,regr_r2(base_fare,driver_pay) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 124. Paired-data quality for fare and pay by dropoff zone
SELECT dropoff_zone_key AS segment,count(*) AS trips,count(*) FILTER (WHERE base_fare IS NULL OR driver_pay IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE base_fare<0 OR driver_pay<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 125. Association of distance and duration by dropoff zone
SELECT dropoff_zone_key AS segment,regr_count(miles,duration_minutes) AS paired_n,corr(miles,duration_minutes) AS correlation,regr_slope(miles,duration_minutes) AS slope,regr_r2(miles,duration_minutes) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 126. Paired-data quality for distance and duration by dropoff zone
SELECT dropoff_zone_key AS segment,count(*) AS trips,count(*) FILTER (WHERE miles IS NULL OR duration_minutes IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE miles<0 OR duration_minutes<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 127. Association of fare and distance by service date
SELECT date_key AS segment,regr_count(base_fare,miles) AS paired_n,corr(base_fare,miles) AS correlation,regr_slope(base_fare,miles) AS slope,regr_r2(base_fare,miles) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 128. Paired-data quality for fare and distance by service date
SELECT date_key AS segment,count(*) AS trips,count(*) FILTER (WHERE base_fare IS NULL OR miles IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE base_fare<0 OR miles<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 129. Association of pay and distance by service date
SELECT date_key AS segment,regr_count(driver_pay,miles) AS paired_n,corr(driver_pay,miles) AS correlation,regr_slope(driver_pay,miles) AS slope,regr_r2(driver_pay,miles) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 130. Paired-data quality for pay and distance by service date
SELECT date_key AS segment,count(*) AS trips,count(*) FILTER (WHERE driver_pay IS NULL OR miles IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE driver_pay<0 OR miles<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 131. Association of fare and duration by service date
SELECT date_key AS segment,regr_count(base_fare,duration_minutes) AS paired_n,corr(base_fare,duration_minutes) AS correlation,regr_slope(base_fare,duration_minutes) AS slope,regr_r2(base_fare,duration_minutes) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 132. Paired-data quality for fare and duration by service date
SELECT date_key AS segment,count(*) AS trips,count(*) FILTER (WHERE base_fare IS NULL OR duration_minutes IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE base_fare<0 OR duration_minutes<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 133. Association of wait and duration by service date
SELECT date_key AS segment,regr_count(wait_minutes,duration_minutes) AS paired_n,corr(wait_minutes,duration_minutes) AS correlation,regr_slope(wait_minutes,duration_minutes) AS slope,regr_r2(wait_minutes,duration_minutes) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 134. Paired-data quality for wait and duration by service date
SELECT date_key AS segment,count(*) AS trips,count(*) FILTER (WHERE wait_minutes IS NULL OR duration_minutes IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE wait_minutes<0 OR duration_minutes<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 135. Association of fare and pay by service date
SELECT date_key AS segment,regr_count(base_fare,driver_pay) AS paired_n,corr(base_fare,driver_pay) AS correlation,regr_slope(base_fare,driver_pay) AS slope,regr_r2(base_fare,driver_pay) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 136. Paired-data quality for fare and pay by service date
SELECT date_key AS segment,count(*) AS trips,count(*) FILTER (WHERE base_fare IS NULL OR driver_pay IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE base_fare<0 OR driver_pay<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 137. Association of distance and duration by service date
SELECT date_key AS segment,regr_count(miles,duration_minutes) AS paired_n,corr(miles,duration_minutes) AS correlation,regr_slope(miles,duration_minutes) AS slope,regr_r2(miles,duration_minutes) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 138. Paired-data quality for distance and duration by service date
SELECT date_key AS segment,count(*) AS trips,count(*) FILTER (WHERE miles IS NULL OR duration_minutes IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE miles<0 OR duration_minutes<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 139. Association of fare and distance by hour
SELECT extract(hour from pickup_at) AS segment,regr_count(base_fare,miles) AS paired_n,corr(base_fare,miles) AS correlation,regr_slope(base_fare,miles) AS slope,regr_r2(base_fare,miles) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 140. Paired-data quality for fare and distance by hour
SELECT extract(hour from pickup_at) AS segment,count(*) AS trips,count(*) FILTER (WHERE base_fare IS NULL OR miles IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE base_fare<0 OR miles<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 141. Association of pay and distance by hour
SELECT extract(hour from pickup_at) AS segment,regr_count(driver_pay,miles) AS paired_n,corr(driver_pay,miles) AS correlation,regr_slope(driver_pay,miles) AS slope,regr_r2(driver_pay,miles) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 142. Paired-data quality for pay and distance by hour
SELECT extract(hour from pickup_at) AS segment,count(*) AS trips,count(*) FILTER (WHERE driver_pay IS NULL OR miles IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE driver_pay<0 OR miles<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 143. Association of fare and duration by hour
SELECT extract(hour from pickup_at) AS segment,regr_count(base_fare,duration_minutes) AS paired_n,corr(base_fare,duration_minutes) AS correlation,regr_slope(base_fare,duration_minutes) AS slope,regr_r2(base_fare,duration_minutes) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 144. Paired-data quality for fare and duration by hour
SELECT extract(hour from pickup_at) AS segment,count(*) AS trips,count(*) FILTER (WHERE base_fare IS NULL OR duration_minutes IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE base_fare<0 OR duration_minutes<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 145. Association of wait and duration by hour
SELECT extract(hour from pickup_at) AS segment,regr_count(wait_minutes,duration_minutes) AS paired_n,corr(wait_minutes,duration_minutes) AS correlation,regr_slope(wait_minutes,duration_minutes) AS slope,regr_r2(wait_minutes,duration_minutes) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 146. Paired-data quality for wait and duration by hour
SELECT extract(hour from pickup_at) AS segment,count(*) AS trips,count(*) FILTER (WHERE wait_minutes IS NULL OR duration_minutes IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE wait_minutes<0 OR duration_minutes<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 147. Association of fare and pay by hour
SELECT extract(hour from pickup_at) AS segment,regr_count(base_fare,driver_pay) AS paired_n,corr(base_fare,driver_pay) AS correlation,regr_slope(base_fare,driver_pay) AS slope,regr_r2(base_fare,driver_pay) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 148. Paired-data quality for fare and pay by hour
SELECT extract(hour from pickup_at) AS segment,count(*) AS trips,count(*) FILTER (WHERE base_fare IS NULL OR driver_pay IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE base_fare<0 OR driver_pay<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 149. Association of distance and duration by hour
SELECT extract(hour from pickup_at) AS segment,regr_count(miles,duration_minutes) AS paired_n,corr(miles,duration_minutes) AS correlation,regr_slope(miles,duration_minutes) AS slope,regr_r2(miles,duration_minutes) AS r_squared FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;

-- 150. Paired-data quality for distance and duration by hour
SELECT extract(hour from pickup_at) AS segment,count(*) AS trips,count(*) FILTER (WHERE miles IS NULL OR duration_minutes IS NULL) AS incomplete_pairs,count(*) FILTER (WHERE miles<0 OR duration_minutes<0) AS negative_pairs FROM warehouse.fact_trip GROUP BY 1 ORDER BY 1;