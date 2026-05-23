SELECT pulocationid,
       date_trunc('hour', tpep_pickup_datetime) AS hour,
       COUNT(*)                                  AS trips,
       AVG(fare_amount)                          AS avg_fare,
       SUM(tip_amount) / NULLIF(SUM(fare_amount), 0) AS tip_ratio
FROM trips
WHERE tpep_pickup_datetime >= '2024-01-01'
  AND tpep_pickup_datetime <  '2024-07-01'
GROUP BY pulocationid, hour
ORDER BY trips DESC
LIMIT 100;
