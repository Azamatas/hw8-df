SELECT PULocationID,
       toStartOfHour(tpep_pickup_datetime) AS hour,
       COUNT(*)                            AS trips,
       AVG(fare_amount)                    AS avg_fare,
       SUM(tip_amount) / nullIf(SUM(fare_amount), 0) AS tip_ratio
FROM trips
WHERE tpep_pickup_datetime >= '2024-01-01 00:00:00'
  AND tpep_pickup_datetime <  '2024-07-01 00:00:00'
GROUP BY PULocationID, hour
ORDER BY trips DESC
LIMIT 100;
