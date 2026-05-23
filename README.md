hw8

data: NYC yellow taxi trips, january to june 2024

the query - per pickup location and hour, count trips, avg fare, tip ratio. top 100 by trip count:

```sql
  select PULocationID,
      toStartOfHour(tpep_pickup_datetime) as hour,
      count(*) as trips,
      avg(fare_amount) as avg_fare,
      sum(tip_amount) / nullIf(sum(fare_amount), 0) as tip_ratio
  from trips
  where tpep_pickup_datetime >= '2024-01-01'
      and tpep_pickup_datetime < '2024-07-01'
  group by PULocationID, hour
  order by trips desc
  limit 100;
```

postgres version is the same but with date_trunc('hour', ...) instead of toStartOfHour.

results:
- postgres: 5680 ms, 3669 MB
- clickhouse: 83 ms, 525 MB

so clickhouse was 68 times faster and with 7 times smaller usage of memory! 


why:
- ran EXPLAIN ANALYZE on postgres, it does a seq scan of the whole table then a hash aggregate that spills around 1GB to disk because it doesn't fit in memory. the btree on pickup datetime doesn't help here since the query covers all 6 months
- clickhouse only reads the 4 columns it needs (PULocationID, pickup time, fare, tip) out of 19. stats say 16 bytes per row vs postgres reading the full row. also it keeps columns compressed

so column store reads way less data because it skips unused columns, compression shrinks it even more. exactly the kind of query columnar dbs are built for. 
