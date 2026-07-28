select * from gold_price



--1. Find the gaps between dates that are greater than or equal to 2 days.
WITH gaps AS (
    SELECT 
        a_date,
        LEAD(a_date) OVER (ORDER BY a_date) AS next_date,
        (LEAD(a_date) OVER (ORDER BY a_date) - a_date) AS gap_days
    FROM gold_price
)
SELECT *
FROM gaps
WHERE gap_days >= 2
ORDER BY a_date;




--2.For each month of every year, calculate the highest and lowest gold prices and assess volatility.
SELECT 
   EXTRACT (MONTH  FROM a_date) AS month,
    EXTRACT (YEAR  FROM a_date) AS year,
    MAX(high) AS highest_price_of_the_month,
    MIN(low) AS lowest_price_of_the_month
FROM gold_price
GROUP BY  EXTRACT(MONTH FROM a_date), EXTRACT(YEAR FROM a_date)
ORDER BY  year ;





--3.Identify the highest and lowest gold prices for each year.
SELECT 
  EXTRACT (YEAR  FROM a_date) AS year,
    MAX(high) AS highest_price_of_the_year,
    MIN(low) AS lowest_price_of_the_year
FROM gold_price
GROUP BY EXTRACT(YEAR FROM a_date)
ORDER BY year;





--4. Identify the monthly highest and lowest opening gold prices for each year.
SELECT 
    TO_CHAR(a_date, 'YYYY-MM') AS year_month,
    MAX(open) AS highest_opening_price_of_the_month,
    MIN(open) AS lowest_opening_price_of_the_month
FROM gold_price
GROUP BY TO_CHAR(a_date, 'YYYY-MM') 
ORDER BY year_month ;




--5. Find the annual highest and lowest opening gold prices.
SELECT 
    EXTRACT(YEAR FROM a_date) AS year,
    MAX(open) AS highest_opening_price_of_the_year,
    MIN(open) AS lowest_opening_price_of_the_year
FROM gold_price
GROUP BY EXTRACT(YEAR FROM a_date)
ORDER BY year;




--6. Find the monthly highest and lowest closing gold prices for each year.
SELECT 
    TO_CHAR(a_date, 'YYYY-MM') AS year_month,
    MAX(close) AS highest_closing_price_of_the_month,
    MIN(close) AS lowest_closing_price_of_the_month
FROM gold_price
GROUP BY TO_CHAR(a_date, 'YYYY-MM')
ORDER BY year_month;




--7. Find the annual highest and lowest closing gold prices.
SELECT 
	TO_CHAR(a_date, 'YYYY') AS month_year,
    MAX(close) AS highest_closing_price_of_the_year,
    MIN(close) AS lowest_closing_price_of_the_year
FROM gold_price
GROUP BY TO_CHAR(a_date, 'YYYY')
ORDER BY month_year;




--8. Compute the YoY growth rate of gold prices.

--    Formula:
--							Closing Price      -  Closing Price
--									Year N		          Year N-1				
--			YoY Change (%)= ----------------------------------------  * 100
--                                      Closing Price
--                                                 Year N-1	


WITH yearly_close AS (
    SELECT 
        EXTRACT(YEAR FROM a_date) AS year,
        -- last trading day's closing price per year
        (ARRAY_AGG(close ORDER BY a_date DESC))[1] AS closing_price
    FROM gold_price
    GROUP BY EXTRACT(YEAR FROM a_date)
)
SELECT 
    year,
    closing_price,
    ROUND(
        ((closing_price - LAG(closing_price) OVER (ORDER BY year)) 
         / LAG(closing_price) OVER (ORDER BY year) * 100)::numeric, 2
    ) AS yoy_percentage_change
FROM yearly_close
ORDER BY year;




--9. What is the monthly total gold trading volume for each year?
SELECT  
	 TO_CHAR(a_date, 'MM-YYYY') AS month_year,
    SUM(volume) AS total_volume
FROM gold_price
GROUP BY TO_CHAR(a_date, 'MM-YYYY'),
	EXTRACT(YEAR FROM a_date),
    EXTRACT(MONTH FROM a_date)
ORDER BY
  	EXTRACT(YEAR FROM a_date), 
    EXTRACT(MONTH FROM a_date);





--10.  For each year, what were the highest and lowest closing prices of gold, how volatile was the market, and how much gold was traded in total?
SELECT 
    EXTRACT(YEAR FROM a_date) AS year,
    MAX(close) AS highest_price,
    MIN(close) AS lowest_price,
    ROUND(((MAX(close) - MIN(close)) / MIN(close) * 100)::numeric, 2) AS volatility_percentage,
    SUM(volume) AS total_volume
FROM gold_price
GROUP BY EXTRACT(YEAR FROM a_date)
ORDER BY year;




--11. For each year, what was the average closing price of gold and the total trading volume?
SELECT 
    EXTRACT(YEAR FROM a_date) AS year,
    ROUND(AVG(close)::numeric, 2) AS avg_price,
    SUM(volume) AS total_volume
FROM gold_price
GROUP BY EXTRACT(YEAR FROM a_date)
ORDER BY year;





