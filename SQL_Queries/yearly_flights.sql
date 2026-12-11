USE airline_db;

-- Query 4: Year-wise Flight Comparison
-- Counts all flight records for each year.

SELECT
    YEAR,
    COUNT(*) AS Total_Flights
FROM flights_raw
GROUP BY YEAR
ORDER BY YEAR;
