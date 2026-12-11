USE airline_db;

SELECT
    OP_UNIQUE_CARRIER AS airline,
    COUNT(*) AS total_flights,
    SUM(CASE WHEN ARR_DEL15 = 1 THEN 1 ELSE 0 END) AS delayed_flights,
    ROUND(
        100.0 * SUM(CASE WHEN ARR_DEL15 = 1 THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS delay_percentage
FROM flights_raw
WHERE CANCELLED = 0
  AND DIVERTED = 0
  AND ARR_DEL15 IS NOT NULL
GROUP BY OP_UNIQUE_CARRIER
ORDER BY delay_percentage DESC;
