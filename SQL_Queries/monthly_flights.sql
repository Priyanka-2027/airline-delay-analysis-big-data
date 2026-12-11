USE airline_db;

-- Query 3: Monthly Flight Trend Analysis
-- Counts all flight records by year and month.

SELECT
    YEAR,
    CASE MONTH
        WHEN 1 THEN 'January'
        WHEN 2 THEN 'February'
        WHEN 3 THEN 'March'
        WHEN 4 THEN 'April'
        WHEN 5 THEN 'May'
        WHEN 6 THEN 'June'
        WHEN 7 THEN 'July'
        WHEN 8 THEN 'August'
        WHEN 9 THEN 'September'
        WHEN 10 THEN 'October'
        WHEN 11 THEN 'November'
        WHEN 12 THEN 'December'
    END AS Month,
    COUNT(*) AS Total_Flights
FROM flights_raw
GROUP BY YEAR, MONTH
ORDER BY YEAR, MONTH;
