USE airline_db;

SELECT
    YEAR,
    MONTH,
    COUNT(*) AS total_flights,
    SUM(CASE WHEN ARR_DEL15 = 1 THEN 1 ELSE 0 END) AS delayed_flights,
    ROUND(AVG(ARR_DELAY_NEW), 2) AS avg_arrival_delay,
    ROUND(
        100.0 * SUM(CASE WHEN ARR_DEL15 = 1 THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS delay_percentage
FROM flights_raw
WHERE CANCELLED = 0
  AND DIVERTED = 0
  AND ARR_DEL15 IS NOT NULL
GROUP BY YEAR, MONTH
ORDER BY YEAR, MONTH;
