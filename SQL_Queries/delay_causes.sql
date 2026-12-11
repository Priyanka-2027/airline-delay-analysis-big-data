USE airline_db;

-- Query 5: Flight Delay Cause Analysis
-- Sums delay minutes for each reported delay category.
-- Cancelled and diverted flights are excluded.

SELECT
    'Carrier' AS Delay_Cause,
    SUM(CARRIER_DELAY) AS Total_Delay_Minutes
FROM flights_raw
WHERE CANCELLED = 0
  AND DIVERTED = 0

UNION ALL

SELECT
    'Weather' AS Delay_Cause,
    SUM(WEATHER_DELAY) AS Total_Delay_Minutes
FROM flights_raw
WHERE CANCELLED = 0
  AND DIVERTED = 0

UNION ALL

SELECT
    'NAS' AS Delay_Cause,
    SUM(NAS_DELAY) AS Total_Delay_Minutes
FROM flights_raw
WHERE CANCELLED = 0
  AND DIVERTED = 0

UNION ALL

SELECT
    'Security' AS Delay_Cause,
    SUM(SECURITY_DELAY) AS Total_Delay_Minutes
FROM flights_raw
WHERE CANCELLED = 0
  AND DIVERTED = 0;
